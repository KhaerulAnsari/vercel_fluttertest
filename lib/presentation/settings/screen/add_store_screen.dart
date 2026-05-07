import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shimmer/shimmer.dart';
import 'package:supabase_test/core/assets/assets.gen.dart';
import 'package:supabase_test/core/components/custom_appbar_widget.dart';
import 'package:supabase_test/core/components/custom_button_widgets.dart';
import 'package:supabase_test/core/components/custom_dropdown_widget.dart';
import 'package:supabase_test/core/components/custom_text_field.dart';
import 'package:supabase_test/core/components/info_dialog.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/image_picker_helper.dart';
import 'package:supabase_test/core/constants/style.dart';
import 'package:supabase_test/data/models/response/store_model.dart';
import 'package:supabase_test/presentation/settings/bloc/store_bloc/store_bloc.dart';
import 'package:supabase_test/presentation/settings/bloc/store_list_bloc/store_list_bloc.dart';

import 'package:unicons/unicons.dart';

import '../bloc/catagory_store_bloc/catagory_store_bloc.dart';

class AddStoreScreen extends StatefulWidget {
  final StoreModel? store;
  const AddStoreScreen({super.key, this.store});

  @override
  State<AddStoreScreen> createState() => _AddStoreScreenState();
}

class _AddStoreScreenState extends State<AddStoreScreen> {
  List<String> categoryShop = ['Makanan', 'Sembako'];

  String nameShop = '';
  String category = '';
  String addressShop = '';

  final _formKey = GlobalKey<FormState>();

  File? selectedImage;

  Future<void> pickImage() async {
    final image = await ImagePickerHelper.pickImage(ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedImage = image;
      });
    }
  }

  @override
  void initState() {
    context.read<CatagoryStoreBloc>().add(
      CatagoryStoreEvent.fetchCategoryStore(),
    );

    if (widget.store != null) {
      nameShop = widget.store!.storeName ?? 'No Name';
      category = widget.store!.storeType ?? 'No Category';
      addressShop = widget.store!.storeAddress ?? 'No Address';
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final key = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      backgroundColor: AppColor.whiteColor,
      appBar: CustomAppbarWidget(title: 'Tambah Toko Baru'),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: AppStyle().defaultMargin),
          children: [
            const SizedBox(height: 20),

            Text('Unggah Foto Toko', style: AppStyle().blackTextStyle),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () {
                pickImage();
              },
              child: DottedBorder(
                options: RoundedRectDottedBorderOptions(
                  color: AppColor.greyColor,
                  strokeWidth: selectedImage != null
                      ? 0
                      : widget.store?.profileUrl?.isNotEmpty == true
                      ? 0
                      : 2,
                  dashPattern: selectedImage != null
                      ? [0, 1]
                      : widget.store?.profileUrl?.isNotEmpty == true
                      ? [0, 1]
                      : [6, 3],
                  radius: Radius.circular(6), // panjang garis & jarak
                ),
                child: Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Color(0xFFFAFAFA),
                    image: selectedImage != null
                        ? DecorationImage(
                            image: FileImage(File(selectedImage!.path)),
                            fit: BoxFit.cover,
                          )
                        : widget.store?.profileUrl?.isNotEmpty == true
                        ? DecorationImage(
                            image: NetworkImage(widget.store!.profileUrl!),
                            fit: BoxFit.cover,
                          )
                        : null,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: selectedImage != null
                      ? null
                      : widget.store?.profileUrl?.isNotEmpty == true
                      ? null
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              UniconsLine.camera_plus,
                              color: AppColor.greyColor,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Tambah Foto Toko',
                              style: AppStyle().greyTextStyle,
                            ),
                          ],
                        ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            CustomTextField(
              isRequired: true,
              title: 'Nama Toko',
              hintText: 'Masukkan nama toko.....',
              textEditingController: TextEditingController(text: nameShop),
              onChanged: (value) {
                nameShop = value;
              },
              validator: (value) {
                if (value.isEmpty) {
                  return 'Nama toko tidak boleh kosong.';
                }
              },
            ),

            const SizedBox(height: 16),

            BlocBuilder<CatagoryStoreBloc, CatagoryStoreState>(
              builder: (context, state) {
                return state.maybeWhen(
                  orElse: () {
                    return Text('State Normal');
                  },
                  success: (categorys) {
                    List<String> categoryShop = categorys
                        .map((e) => e.name)
                        .toList();

                    return CustomDropdownWidget(
                      isRequired: true,
                      title: 'Kategori Toko',
                      itemDropdown: categoryShop,
                      hint: widget.store?.storeType != null
                          ? category
                          : 'Pilih Kategori',
                      onChanged: (value) {
                        category = value;
                      },
                      validator: (value) {
                        if (category.isEmpty) {
                          return 'Kategory toko tidak boleh kosong.';
                        }
                      },
                    );
                  },
                  loading: () {
                    return CustomDropdownWidget(
                      isRequired: true,
                      title: 'Kategori Toko',
                      itemDropdown: const [],
                      hint: 'Memuat...', // ✅ loading hint
                      onChanged: (value) {},
                      hintWidget: Shimmer.fromColors(
                        baseColor: Colors.grey.shade500,
                        highlightColor: Colors.grey.shade300,
                        child: Text(
                          'Memuat kategori toko...',
                          style: AppStyle().whiteTextStyle.copyWith(
                            fontSize: 14,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 16),

            CustomTextField(
              isRequired: true,
              title: 'Alamat Toko',
              hintText: 'Masukkan alamat toko.....',
              textEditingController: TextEditingController(text: addressShop),
              maxlines: 3,
              onChanged: (value) {
                addressShop = value;
              },
              validator: (value) {
                if (value.isEmpty) {
                  return 'Alamat toko tidak boleh kosong.';
                }
              },
            ),

            const SizedBox(height: 24),

            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: AppColor.greenColor.withValues(alpha: 0.2),
              ),
              child: Row(
                spacing: 12,
                children: [
                  Icon(UniconsLine.info_circle, color: AppColor.greenColor),
                  Expanded(
                    child: Text(
                      'Pastikan informasi yang Anda masukkan sudah benar sebelum menyimpan toko baru anda.',
                      style: AppStyle().normalTextStyle.copyWith(
                        color: AppColor.greenColor,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            BlocConsumer<StoreBloc, StoreState>(
              listener: (context, state) {
                if (state.createStatus == StoreStatus.success ||
                    state.updateStatus == StoreStatus.success) {
                  Navigator.pop(context);

                  context.read<StoreListBloc>().add(
                    StoreListEvent.fetchListStore(key),
                  );

                  showDialog(
                    barrierDismissible: false,
                    context: context,
                    builder: (context) => InfoDialog(
                      imageUrl: Assets.icons.icDialogSucccess.path,
                      title: 'Berhasil!',
                      subtitle: state.message ?? 'Toko berhasil dibuat',
                      button: CustomButtonWidgets(
                        title: 'Kembali',
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  );

                  context.read<StoreBloc>().add(const StoreEvent.reset());
                }

                if (state.createStatus == StoreStatus.failure ||
                    state.updateStatus == StoreStatus.failure) {
                  showDialog(
                    barrierDismissible: false,
                    context: context,
                    builder: (context) => InfoDialog(
                      imageUrl: Assets.icons.icDialogError.path,
                      title: 'Terjadi Kesalahan',
                      subtitle: state.message ?? 'Gagal membuat toko baru',
                      button: CustomButtonWidgets(
                        bgButtonColor: AppColor.redColor,
                        title: 'Kembali',
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  );
                }
              },
              builder: (context, state) {
                return CustomButtonWidgets(
                  title: widget.store != null ? 'Edit Toko' : 'Simpan Toko',
                  isLoading:
                      state.updateStatus == StoreStatus.loading ||
                      state.createStatus == StoreStatus.loading,
                  onPressed:
                      state.updateStatus == StoreStatus.loading ||
                          state.createStatus == StoreStatus.loading
                      ? null
                      : () {
                          if (!_formKey.currentState!.validate()) {
                            return;
                          } else {
                            StoreModel store = StoreModel(
                              id: widget.store?.id,
                              userId: key,
                              storeName: nameShop,
                              storeType: category,
                              storeAddress: addressShop,
                              profileUrl: widget.store?.profileUrl,
                            );

                            if (widget.store != null) {
                              context.read<StoreBloc>().add(
                                StoreEvent.update(store, selectedImage),
                              );
                            } else {
                              context.read<StoreBloc>().add(
                                StoreEvent.create(store, selectedImage),
                              );
                            }
                          }
                        },
                );
              },
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
