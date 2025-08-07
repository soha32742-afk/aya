import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../../core/providers/auction_provider.dart';
import '../../core/localization/app_localizations.dart';
import '../../core/theme/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../shared/widgets/custom_app_bar.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/models/auction_model.dart';
import '../../core/utils/color_utils.dart';

class AddAuctionScreen extends StatefulWidget {
  const AddAuctionScreen({super.key});

  @override
  State<AddAuctionScreen> createState() => _AddAuctionScreenState();
}

class _AddAuctionScreenState extends State<AddAuctionScreen> with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _startingPriceController = TextEditingController();
  final _locationController = TextEditingController();
  final PageController _pageController = PageController();
  
  String _selectedCategory = AppConstants.auctionCategories.first;
  DateTime _selectedEndDate = DateTime.now().add(const Duration(days: 7));
  TimeOfDay _selectedEndTime = TimeOfDay.now();
  final List<File> _selectedImages = [];
  int _currentStep = 0;
  final int _totalSteps = 3;

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _startingPriceController.dispose();
    _locationController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: CustomAppBar(
        title: 'add_auction_title',
        actions: [
          TextButton(
            onPressed: _clearForm,
            child: Text(
              AppLocalizations.tr(context, 'clear'),
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildStepIndicator(context, theme),
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) => setState(() => _currentStep = index),
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildBasicInfoStep(context, theme),
                _buildImagesStep(context, theme),
                _buildReviewStep(context, theme),
              ],
            ),
          ),
          _buildBottomNavigation(context, theme),
        ],
      ),
    );
  }

  Widget _buildStepIndicator(BuildContext context, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Row(
        children: List.generate(_totalSteps, (index) {
          final isActive = index == _currentStep;
          final isCompleted = index < _currentStep;
          
          return Expanded(
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: isCompleted
                        ? AppColors.success
                        : isActive
                            ? theme.colorScheme.primary
                            : ColorUtils.withAlpha(theme.colorScheme.outline, ColorUtils.alpha30),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    isCompleted
                        ? Icons.check_rounded
                        : Icons.circle_outlined,
                    color: isCompleted || isActive
                        ? Colors.white
                        : ColorUtils.withAlpha(theme.colorScheme.onSurface, ColorUtils.alpha50),
                  ),
                ),
                if (index < _totalSteps - 1)
                  Expanded(
                    child: Container(
                      height: 2,
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      color: isCompleted
                          ? AppColors.success
                          : theme.colorScheme.outline.withValues(alpha: 0.3),
                    ),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildBasicInfoStep(BuildContext context, ThemeData theme) {
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.tr(context, 'basic_information'),
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            
            // Title
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: AppLocalizations.tr(context, 'title'),
                hintText: AppLocalizations.tr(context, 'enter_auction_title'),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return AppLocalizations.tr(context, 'title_required');
                }
                if (value.trim().length < 10) {
                  return AppLocalizations.tr(context, 'title_too_short');
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            
            // Description
            TextFormField(
              controller: _descriptionController,
              maxLines: 4,
              decoration: InputDecoration(
                labelText: AppLocalizations.tr(context, 'description'),
                hintText: AppLocalizations.tr(context, 'enter_detailed_description'),
                alignLabelWithHint: true,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return AppLocalizations.tr(context, 'description_required');
                }
                if (value.trim().length < 20) {
                  return AppLocalizations.tr(context, 'description_too_short');
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            
            // Category
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: InputDecoration(
                labelText: AppLocalizations.tr(context, 'category'),
              ),
              items: AppConstants.auctionCategories.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(AppLocalizations.tr(context, category)),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _selectedCategory = value);
                }
              },
            ),
            const SizedBox(height: 20),
            
            // Starting Price
            TextFormField(
              controller: _startingPriceController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: AppLocalizations.tr(context, 'starting_price'),
                hintText: '100',
                prefixIcon: const Icon(Icons.attach_money_rounded),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return AppLocalizations.tr(context, 'price_required');
                }
                final price = double.tryParse(value);
                if (price == null || price <= 0) {
                  return AppLocalizations.tr(context, 'price_invalid');
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            
            // Location
            TextFormField(
              controller: _locationController,
              decoration: InputDecoration(
                labelText: AppLocalizations.tr(context, 'location'),
                hintText: AppLocalizations.tr(context, 'enter_location'),
                prefixIcon: const Icon(Icons.location_on_rounded),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return AppLocalizations.tr(context, 'location_required');
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            
            // End Date & Time
            _buildDateTimeSection(context, theme),
          ],
        ),
      ),
    );
  }

  Widget _buildDateTimeSection(BuildContext context, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppLocalizations.tr(context, 'auction_end_time'),
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () => _selectDate(context),
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorUtils.withAlpha(theme.colorScheme.outline, ColorUtils.alpha30)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.calendar_today_rounded, color: theme.colorScheme.primary),
                      const SizedBox(width: 12),
                      Text(
                        '${_selectedEndDate.day}/${_selectedEndDate.month}/${_selectedEndDate.year}',
                        style: theme.textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: InkWell(
                onTap: () => _selectTime(context),
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: ColorUtils.withAlpha(theme.colorScheme.outline, ColorUtils.alpha30)),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.access_time_rounded, color: theme.colorScheme.primary),
                      const SizedBox(width: 12),
                      Text(
                        _selectedEndTime.format(context),
                        style: theme.textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildImagesStep(BuildContext context, ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.tr(context, 'upload_images'),
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            AppLocalizations.tr(context, 'upload_images_description'),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: ColorUtils.withAlpha(theme.colorScheme.onSurface, ColorUtils.alpha70),
            ),
          ),
          const SizedBox(height: 24),
          
          // Image Grid
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1,
            ),
            itemCount: _selectedImages.length + 1,
            itemBuilder: (context, index) {
              if (index == _selectedImages.length) {
                return _buildAddImageCard(context, theme);
              }
              return _buildImageCard(context, theme, index);
            },
          ),
          
          const SizedBox(height: 24),
          
          // Image Upload Guidelines
          _buildImageGuidelines(context, theme),
        ],
      ),
    );
  }

  Widget _buildAddImageCard(BuildContext context, ThemeData theme) {
    return InkWell(
      onTap: _pickImage,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            color: theme.colorScheme.primary,
            width: 2,
            style: BorderStyle.solid,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.add_photo_alternate_rounded,
              size: 48,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.tr(context, 'add_image'),
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageCard(BuildContext context, ThemeData theme, int index) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
              image: FileImage(_selectedImages[index]),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: InkWell(
            onTap: () => _removeImage(index),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.close_rounded,
                color: Colors.white,
                size: 16,
              ),
            ),
          ),
        ),
        if (index == 0)
          Positioned(
            bottom: 8,
            left: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                AppLocalizations.tr(context, 'main_image'),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildImageGuidelines(BuildContext context, ThemeData theme) {
    final guidelines = [
      'image_guideline_1',
      'image_guideline_2',
      'image_guideline_3',
      'image_guideline_4',
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorUtils.withAlpha(theme.colorScheme.primary, ColorUtils.alpha10),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.tr(context, 'image_guidelines'),
            style: theme.textTheme.titleMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...guidelines.map((guideline) => Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.check_circle_rounded,
                  size: 16,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    AppLocalizations.tr(context, guideline),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildReviewStep(BuildContext context, ThemeData theme) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.tr(context, 'review_auction'),
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          
          // Preview Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: ColorUtils.blackWithAlpha(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_selectedImages.isNotEmpty) ...[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(
                      _selectedImages.first,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                
                Text(
                  _titleController.text,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                
                Text(
                  _descriptionController.text,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: ColorUtils.withAlpha(theme.colorScheme.onSurface, ColorUtils.alpha70),
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    Icon(
                      Icons.attach_money_rounded,
                      size: 20,
                      color: theme.colorScheme.primary,
                    ),
                    Text(
                      '\$${_startingPriceController.text}',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.location_on_rounded,
                      size: 20,
                      color: ColorUtils.withAlpha(theme.colorScheme.onSurface, ColorUtils.alpha60),
                    ),
                    Text(
                      _locationController.text,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Terms and Conditions
          _buildTermsSection(context, theme),
        ],
      ),
    );
  }

  Widget _buildTermsSection(BuildContext context, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: theme.colorScheme.outline.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.tr(context, 'terms_and_conditions'),
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            AppLocalizations.tr(context, 'terms_text'),
            style: theme.textTheme.bodySmall?.copyWith(
              color: ColorUtils.withAlpha(theme.colorScheme.onSurface, ColorUtils.alpha70),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation(BuildContext context, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          if (_currentStep > 0) ...[
            Expanded(
              child: CustomButton(
                text: 'previous',
                variant: ButtonVariant.outline,
                onPressed: _previousStep,
              ),
            ),
            const SizedBox(width: 16),
          ],
          Expanded(
            child: Consumer<AuctionProvider>(
              builder: (context, provider, child) {
                return CustomButton(
                  text: _currentStep == _totalSteps - 1 ? 'publish' : 'next',
                  variant: ButtonVariant.primary,
                  isLoading: provider.isLoading,
                  onPressed: _currentStep == _totalSteps - 1 ? _publishAuction : _nextStep,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _nextStep() {
    if (_currentStep == 0 && !_formKey.currentState!.validate()) {
      return;
    }
    
    if (_currentStep == 1 && _selectedImages.isEmpty) {
      _showSnackBar(context, AppLocalizations.tr(context, 'at_least_one_image_required'));
      return;
    }
    
    if (_currentStep < _totalSteps - 1) {
      setState(() => _currentStep++);
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _publishAuction() {
    if (!_formKey.currentState!.validate()) {
      setState(() => _currentStep = 0);
      _pageController.animateToPage(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      return;
    }

    final endDateTime = DateTime(
      _selectedEndDate.year,
      _selectedEndDate.month,
      _selectedEndDate.day,
      _selectedEndTime.hour,
      _selectedEndTime.minute,
    );

    final auction = AuctionModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      category: _selectedCategory,
      startingPrice: double.parse(_startingPriceController.text),
      currentPrice: double.parse(_startingPriceController.text),
      sellerId: 'current_user',
      sellerName: 'Current User',
      imageUrls: _selectedImages.map((file) => file.path).toList(),
      startTime: DateTime.now(),
      endTime: endDateTime,
      location: _locationController.text.trim(),
      isActive: true,
      isFeatured: false,
      bidCount: 0,
      bids: [],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    context.read<AuctionProvider>().addAuction(auction).then((_) {
      if (mounted) {
        _showSnackBar(context, AppLocalizations.tr(context, 'auction_published_successfully'));
        _clearForm();
        Navigator.pop(context);
      }
    }).catchError((error) {
      if (mounted) {
        _showSnackBar(context, AppLocalizations.tr(context, 'publish_failed'));
      }
    });
  }

  void _clearForm() {
    _titleController.clear();
    _descriptionController.clear();
    _startingPriceController.clear();
    _locationController.clear();
    setState(() {
      _selectedCategory = AppConstants.auctionCategories.first;
      _selectedEndDate = DateTime.now().add(const Duration(days: 7));
      _selectedEndTime = TimeOfDay.now();
      _selectedImages.clear();
      _currentStep = 0;
    });
    _pageController.animateToPage(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedEndDate,
      firstDate: DateTime.now().add(const Duration(hours: 1)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    
    if (picked != null) {
      setState(() => _selectedEndDate = picked);
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedEndTime,
    );
    
    if (picked != null) {
      setState(() => _selectedEndTime = picked);
    }
  }

  Future<void> _pickImage() async {
    if (_selectedImages.length >= AppConstants.maxImagesPerAuction) {
      if (mounted) {
        _showSnackBar(context, AppLocalizations.tr(context, 'max_images_reached'));
      }
      return;
    }

    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    
    if (pickedFile != null && mounted) {
      final file = File(pickedFile.path);
      final fileSize = await file.length();
      
      if (fileSize > AppConstants.maxImageSize) {
        if (mounted) {
          _showSnackBar(context, AppLocalizations.tr(context, 'image_too_large'));
        }
        return;
      }
      
      if (mounted) {
        setState(() => _selectedImages.add(file));
      }
    }
  }

  void _removeImage(int index) {
    setState(() => _selectedImages.removeAt(index));
  }

  void _showSnackBar(BuildContext context, String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}