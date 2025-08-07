import 'package:flutter/foundation.dart';
import '../../shared/models/auction_model.dart';

class AuctionProvider extends ChangeNotifier {
  List<AuctionModel> _auctions = [];
  final List<AuctionModel> _favoriteAuctions = [];
  final List<AuctionModel> _myAuctions = [];
  final List<AuctionModel> _myBids = [];
  String _selectedCategory = 'all';
  String _sortBy = 'recently_added';
  String _searchQuery = '';
  bool _isLoading = false;
  String? _error;

  AuctionProvider() {
    _initializeMockData();
  }

  // Getters
  List<AuctionModel> get auctions => _filteredAuctions;
  List<AuctionModel> get favoriteAuctions => _favoriteAuctions;
  List<AuctionModel> get myAuctions => _myAuctions;
  List<AuctionModel> get myBids => _myBids;
  String get selectedCategory => _selectedCategory;
  String get sortBy => _sortBy;
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<AuctionModel> get featuredAuctions => 
      _auctions.where((auction) => auction.isFeatured).take(5).toList();

  List<AuctionModel> get activeAuctions => 
      _auctions.where((auction) => auction.isActive && !auction.hasEnded).toList();

  List<AuctionModel> get endingSoonAuctions => 
      _auctions.where((auction) => auction.isEndingSoon).toList();

  List<AuctionModel> get _filteredAuctions {
    var filtered = List<AuctionModel>.from(_auctions);

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((auction) =>
          auction.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          auction.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          auction.location.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          auction.sellerName.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    }

    // Apply category filter
    if (_selectedCategory != 'all') {
      filtered = filtered.where((auction) => 
          auction.category == _selectedCategory).toList();
    }

    // Apply sorting
    switch (_sortBy) {
      case 'price_low_high':
        filtered.sort((a, b) => a.currentPrice.compareTo(b.currentPrice));
        break;
      case 'price_high_low':
        filtered.sort((a, b) => b.currentPrice.compareTo(a.currentPrice));
        break;
      case 'ending_soon':
        filtered.sort((a, b) => a.endTime.compareTo(b.endTime));
        break;
      case 'recently_added':
      default:
        filtered.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
    }

    return filtered;
  }

  void _initializeMockData() {
    final now = DateTime.now();
    
    _auctions = [
      // Electronics
      AuctionModel(
        id: '1',
        title: 'iPhone 15 Pro Max - 256GB',
        description: 'جهاز iPhone 15 Pro Max جديد، 256GB، تيتانيوم طبيعي. الجهاز لم يُستخدم وما زال في الصندوق الأصلي مع جميع الإكسسوارات.',
        imageUrls: [
          'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/iphone-15-pro-finish-select-202309-6-7inch-naturaltitanium_AV1?wid=5120&hei=2880&fmt=webp&qlt=90&.v=1692845699288',
          'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/iphone-15-pro-finish-select-202309-6-7inch-naturaltitanium_AV2?wid=5120&hei=2880&fmt=webp&qlt=90&.v=1692845699288'
        ],
        startingPrice: 800.0,
        currentPrice: 1250.0,
        startTime: now.subtract(const Duration(days: 2)),
        endTime: now.add(const Duration(hours: 6)),
        location: 'الرياض، السعودية',
        category: 'electronics',
        sellerId: 'seller1',
        sellerName: 'أحمد محمد',
        bidCount: 15,
        isActive: true,
        isFeatured: true,
        bids: _generateMockBids('1', 15),
        createdAt: now.subtract(const Duration(days: 2)),
        updatedAt: now.subtract(const Duration(minutes: 5)),
      ),
      
      AuctionModel(
        id: '2',
        title: 'MacBook Air M2 - 13 inch',
        description: 'لابتوب MacBook Air مع معالج M2، 8GB RAM، 256GB SSD. استُخدم بعناية لمدة شهرين فقط. مناسب للطلاب والمحترفين.',
        imageUrls: [
          'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/macbook-air-midnight-select-20220606?wid=904&hei=840&fmt=jpeg&qlt=90&.v=1653084303665',
          'https://store.storeimages.cdn-apple.com/4982/as-images.apple.com/is/macbook-air-og-202206?wid=600&hei=315&fmt=jpeg&qlt=95&.v=1654014007492'
        ],
        startingPrice: 600.0,
        currentPrice: 890.0,
        startTime: now.subtract(const Duration(days: 1)),
        endTime: now.add(const Duration(days: 1, hours: 4)),
        location: 'جدة، السعودية',
        category: 'electronics',
        sellerId: 'seller2',
        sellerName: 'فاطمة العلي',
        bidCount: 8,
        isActive: true,
        isFeatured: true,
        bids: _generateMockBids('2', 8),
        createdAt: now.subtract(const Duration(days: 1)),
        updatedAt: now.subtract(const Duration(hours: 2)),
      ),

      // Cars
      AuctionModel(
        id: '3',
        title: 'تويوتا كامري 2022 - هايبرد',
        description: 'سيارة تويوتا كامري هايبرد 2022، لون أبيض لؤلؤي، ماشية 35,000 كم فقط. تحت الضمان، سيرفس منتظم، حالة ممتازة.',
        imageUrls: [
          'https://www.toyota.com/imgix/content/dam/toyota/vehicles/2022/camry/overview/1_2022_camry_xle_awd_celestialsilvermetallic_l.jpg',
          'https://www.toyota.com/imgix/content/dam/toyota/vehicles/2022/camry/overview/2022_camry_interiorshot.jpg'
        ],
        startingPrice: 15000.0,
        currentPrice: 18500.0,
        startTime: now.subtract(const Duration(hours: 12)),
        endTime: now.add(const Duration(days: 3)),
        location: 'الدمام، السعودية',
        category: 'cars',
        sellerId: 'seller3',
        sellerName: 'خالد الشمري',
        bidCount: 12,
        isActive: true,
        isFeatured: true,
        bids: _generateMockBids('3', 12),
        createdAt: now.subtract(const Duration(hours: 12)),
        updatedAt: now.subtract(const Duration(minutes: 30)),
      ),

      AuctionModel(
        id: '4',
        title: 'BMW X3 2020 - فئة فاخرة',
        description: 'BMW X3 2020، محرك 2.0 تيربو، فئة فاخرة مع جميع الإضافات. فتحة سقف، مقاعد جلد، نظام ملاحة، كاميرا 360.',
        imageUrls: [
          'https://www.bmwusa.com/content/dam/bmw/common/vehicles/2020/x3/series/overview/bmw-2020-x3-series-gallery-image-01-890x606.jpg',
          'https://www.bmwusa.com/content/dam/bmw/common/vehicles/2020/x3/series/overview/bmw-2020-x3-series-gallery-interior-01-890x606.jpg'
        ],
        startingPrice: 22000.0,
        currentPrice: 26800.0,
        startTime: now.subtract(const Duration(days: 3)),
        endTime: now.add(const Duration(hours: 18)),
        location: 'الرياض، السعودية',
        category: 'cars',
        sellerId: 'seller4',
        sellerName: 'سارة القحطاني',
        bidCount: 9,
        isActive: true,
        isFeatured: false,
        bids: _generateMockBids('4', 9),
        createdAt: now.subtract(const Duration(days: 3)),
        updatedAt: now.subtract(const Duration(hours: 1)),
      ),

      // Fashion & Jewelry
      AuctionModel(
        id: '5',
        title: 'ساعة رولكس سابمارينر - أصلية',
        description: 'ساعة رولكس سابمارينر أصلية مع الأوراق والصندوق. حالة ممتازة، اشتُريت من معرض رسمي. موديل حديث 2023.',
        imageUrls: [
          'https://content.rolex.com/dam/2023-11/upright-bba-with-shadow/m126610lv-0002.png?impolicy=v6-upright&imwidth=270',
          'https://content.rolex.com/dam/2023-11/upright-bba-with-shadow/m126610lv-0002_001.png?impolicy=v6-upright&imwidth=270'
        ],
        startingPrice: 8000.0,
        currentPrice: 12500.0,
        startTime: now.subtract(const Duration(hours: 6)),
        endTime: now.add(const Duration(days: 2, hours: 12)),
        location: 'دبي، الإمارات',
        category: 'fashion_jewelry',
        sellerId: 'seller5',
        sellerName: 'عبدالله النعيمي',
        bidCount: 23,
        isActive: true,
        isFeatured: true,
        bids: _generateMockBids('5', 23),
        createdAt: now.subtract(const Duration(hours: 6)),
        updatedAt: now.subtract(const Duration(minutes: 10)),
      ),

      // Home & Furniture
      AuctionModel(
        id: '6',
        title: 'طقم غرفة جلوس إيطالي فاخر',
        description: 'طقم غرفة جلوس إيطالي فاخر، جلد طبيعي، يتكون من 3 قطع (3+2+1). حالة ممتازة، استُخدم قليلاً جداً.',
        imageUrls: [
          'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2340&q=80',
          'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2340&q=80'
        ],
        startingPrice: 1500.0,
        currentPrice: 2100.0,
        startTime: now.subtract(const Duration(days: 1, hours: 8)),
        endTime: now.add(const Duration(days: 4)),
        location: 'الكويت، الكويت',
        category: 'home_furniture',
        sellerId: 'seller6',
        sellerName: 'مريم الصالح',
        bidCount: 7,
        isActive: true,
        isFeatured: false,
        bids: _generateMockBids('6', 7),
        createdAt: now.subtract(const Duration(days: 1, hours: 8)),
        updatedAt: now.subtract(const Duration(hours: 3)),
      ),

      // Art & Antiques
      AuctionModel(
        id: '7',
        title: 'لوحة فنية أصلية - فنان مشهور',
        description: 'لوحة فنية أصلية للفنان المشهور محمد الشريف. رُسمت بالألوان الزيتية على القماش، حجم 80x60 سم. مع شهادة الأصالة.',
        imageUrls: [
          'https://images.unsplash.com/photo-1541961017774-22349e4a1262?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2340&q=80',
          'https://images.unsplash.com/photo-1578321272176-b7bbc0679853?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2340&q=80'
        ],
        startingPrice: 800.0,
        currentPrice: 1350.0,
        startTime: now.subtract(const Duration(hours: 2)),
        endTime: now.add(const Duration(days: 5)),
        location: 'بيروت، لبنان',
        category: 'art_antiques',
        sellerId: 'seller7',
        sellerName: 'كريم حداد',
        bidCount: 11,
        isActive: true,
        isFeatured: true,
        bids: _generateMockBids('7', 11),
        createdAt: now.subtract(const Duration(hours: 2)),
        updatedAt: now.subtract(const Duration(minutes: 15)),
      ),

      // Sports
      AuctionModel(
        id: '8',
        title: 'دراجة هوائية جبلية - Trek',
        description: 'دراجة هوائية جبلية من ماركة Trek، موديل حديث مع 21 غيار. إطارات جديدة، مناسبة للمحترفين والهواة.',
        imageUrls: [
          'https://images.unsplash.com/photo-1558618047-3c8c76ca7d13?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2342&q=80',
          'https://images.unsplash.com/photo-1502744688674-c619d1586c9e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2340&q=80'
        ],
        startingPrice: 300.0,
        currentPrice: 485.0,
        startTime: now.subtract(const Duration(days: 1)),
        endTime: now.add(const Duration(hours: 8)),
        location: 'عمان، الأردن',
        category: 'sports',
        sellerId: 'seller8',
        sellerName: 'يوسف المومني',
        bidCount: 6,
        isActive: true,
        isFeatured: false,
        bids: _generateMockBids('8', 6),
        createdAt: now.subtract(const Duration(days: 1)),
        updatedAt: now.subtract(const Duration(hours: 4)),
      ),

      // Books
      AuctionModel(
        id: '9',
        title: 'مجموعة كتب أدبية نادرة',
        description: 'مجموعة من الكتب الأدبية النادرة والقديمة، تشمل أعمال نجيب محفوظ وطه حسين. طبعات أولى ونادرة.',
        imageUrls: [
          'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2340&q=80',
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2340&q=80'
        ],
        startingPrice: 150.0,
        currentPrice: 280.0,
        startTime: now.subtract(const Duration(hours: 4)),
        endTime: now.add(const Duration(days: 6)),
        location: 'القاهرة، مصر',
        category: 'books',
        sellerId: 'seller9',
        sellerName: 'أميرة سليم',
        bidCount: 4,
        isActive: true,
        isFeatured: false,
        bids: _generateMockBids('9', 4),
        createdAt: now.subtract(const Duration(hours: 4)),
        updatedAt: now.subtract(const Duration(minutes: 45)),
      ),

      // Collectibles
      AuctionModel(
        id: '10',
        title: 'مجموعة عملات معدنية نادرة',
        description: 'مجموعة من العملات المعدنية النادرة من مختلف البلدان والعصور. تشمل عملات عثمانية وعربية قديمة.',
        imageUrls: [
          'https://images.unsplash.com/photo-1541006008743-64013b8f5e8f?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2340&q=80',
          'https://images.unsplash.com/photo-1621905252472-e05c2d0d3546?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2340&q=80'
        ],
        startingPrice: 500.0,
        currentPrice: 750.0,
        startTime: now.subtract(const Duration(days: 2, hours: 6)),
        endTime: now.add(const Duration(hours: 12)),
        location: 'تونس، تونس',
        category: 'collectibles',
        sellerId: 'seller10',
        sellerName: 'منصور البوزيدي',
        bidCount: 8,
        isActive: true,
        isFeatured: false,
        bids: _generateMockBids('10', 8),
        createdAt: now.subtract(const Duration(days: 2, hours: 6)),
        updatedAt: now.subtract(const Duration(hours: 2)),
      ),

      // Real Estate
      AuctionModel(
        id: '11',
        title: 'شقة فاخرة - 3 غرف وصالة',
        description: 'شقة فاخرة في موقع مميز، 3 غرف نوم وصالة، مساحة 150 متر مربع. إطلالة رائعة، تشطيب ممتاز، موقف سيارة.',
        imageUrls: [
          'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2340&q=80',
          'https://images.unsplash.com/photo-1571508601891-ca5e7a713859?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2340&q=80'
        ],
        startingPrice: 80000.0,
        currentPrice: 95000.0,
        startTime: now.subtract(const Duration(days: 5)),
        endTime: now.add(const Duration(days: 10)),
        location: 'أبوظبي، الإمارات',
        category: 'real_estate',
        sellerId: 'seller11',
        sellerName: 'محمد الزعابي',
        bidCount: 3,
        isActive: true,
        isFeatured: true,
        bids: _generateMockBids('11', 3),
        createdAt: now.subtract(const Duration(days: 5)),
        updatedAt: now.subtract(const Duration(days: 1)),
      ),

      // Ended auction for history
      AuctionModel(
        id: '12',
        title: 'PlayStation 5 - جديد',
        description: 'جهاز PlayStation 5 جديد بالكرتون، مع يد تحكم إضافية و3 ألعاب.',
        imageUrls: [
          'https://images.unsplash.com/photo-1606813907291-d86efa9b94db?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2340&q=80'
        ],
        startingPrice: 400.0,
        currentPrice: 650.0,
        startTime: now.subtract(const Duration(days: 7)),
        endTime: now.subtract(const Duration(days: 1)),
        location: 'الرياض، السعودية',
        category: 'electronics',
        sellerId: 'seller12',
        sellerName: 'علي المطيري',
        bidCount: 18,
        isActive: false,
        isFeatured: false,
        bids: _generateMockBids('12', 18),
        createdAt: now.subtract(const Duration(days: 7)),
        updatedAt: now.subtract(const Duration(days: 1)),
      ),
    ];

    // Add some favorites
    _favoriteAuctions.addAll([_auctions[0], _auctions[2], _auctions[4]]);
    
    // Add some my auctions
    _myAuctions.addAll([_auctions[5], _auctions[7]]);
    
    // Add some bids
    _myBids.addAll([_auctions[1], _auctions[3], _auctions[6]]);

    notifyListeners();
  }

  List<BidModel> _generateMockBids(String auctionId, int count) {
    final now = DateTime.now();
    final List<BidModel> bids = [];
    
    final bidders = ['محمد أحمد', 'فاطمة علي', 'خالد محمد', 'سارة سالم', 'أحمد حسن'];
    
    for (int i = 0; i < count; i++) {
      bids.add(BidModel(
        id: 'bid_${auctionId}_$i',
        auctionId: auctionId,
        bidderId: 'bidder_$i',
        bidderName: bidders[i % bidders.length],
        amount: 100.0 + (i * 50),
        timestamp: now.subtract(Duration(hours: count - i)),
        isWinning: i == count - 1, // Last bid is winning
      ));
    }
    
    return bids;
  }

  // Methods
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setSortBy(String sortBy) {
    _sortBy = sortBy;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  void toggleFavorite(String auctionId) {
    final auction = _auctions.firstWhere(
      (a) => a.id == auctionId,
      orElse: () => throw Exception('Auction not found'),
    );

    if (_favoriteAuctions.any((a) => a.id == auctionId)) {
      _favoriteAuctions.removeWhere((a) => a.id == auctionId);
    } else {
      _favoriteAuctions.add(auction);
    }
    notifyListeners();
  }

  bool isFavorite(String auctionId) {
    return _favoriteAuctions.any((a) => a.id == auctionId);
  }

  AuctionModel? getAuction(String id) {
    try {
      return _auctions.firstWhere((a) => a.id == id);
    } catch (e) {
      return null;
    }
  }

  AuctionModel? getAuctionById(String id) {
    return getAuction(id);
  }

  Future<void> refreshAuctions() async {
    _setLoading(true);
    try {
      await Future.delayed(const Duration(seconds: 1));
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> placeBid(String auctionId, double amount) async {
    _setLoading(true);
    try {
      await Future.delayed(const Duration(seconds: 1)); // Simulate API call
      
      final auctionIndex = _auctions.indexWhere((a) => a.id == auctionId);
      if (auctionIndex != -1) {
        final auction = _auctions[auctionIndex];
        final newBid = BidModel(
          id: 'bid_${auctionId}_${DateTime.now().millisecondsSinceEpoch}',
          auctionId: auctionId,
          bidderId: 'current_user',
          bidderName: 'أنت',
          amount: amount,
          timestamp: DateTime.now(),
          isWinning: true,
        );
        
        final updatedBids = List<BidModel>.from(auction.bids);
        // Mark all previous bids as not winning
        for (int i = 0; i < updatedBids.length; i++) {
          updatedBids[i] = BidModel(
            id: updatedBids[i].id,
            auctionId: updatedBids[i].auctionId,
            bidderId: updatedBids[i].bidderId,
            bidderName: updatedBids[i].bidderName,
            amount: updatedBids[i].amount,
            timestamp: updatedBids[i].timestamp,
            isWinning: false,
          );
        }
        updatedBids.add(newBid);
        
        final updatedAuction = auction.copyWith(
          currentPrice: amount,
          bidCount: auction.bidCount + 1,
          bids: updatedBids,
          updatedAt: DateTime.now(),
        );
        _auctions[auctionIndex] = updatedAuction;
        
        // Add to my bids if not already there
        if (!_myBids.any((bid) => bid.id == auctionId)) {
          _myBids.add(updatedAuction);
        }
      }
      notifyListeners();
    } catch (e) {
      _setError('Failed to place bid: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> addAuction(AuctionModel auction) async {
    _setLoading(true);
    try {
      await Future.delayed(const Duration(seconds: 2)); // Simulate API call
      _auctions.add(auction);
      _myAuctions.add(auction);
      notifyListeners();
    } catch (e) {
      _setError('Failed to add auction: $e');
      rethrow;
    } finally {
      _setLoading(false);
    }
  }

  void increaseViewCount(String auctionId) {
    final auctionIndex = _auctions.indexWhere((a) => a.id == auctionId);
    if (auctionIndex != -1) {
      // Since view count isn't part of the model, we'll just trigger a notification
      notifyListeners();
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String? error) {
    _error = error;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}