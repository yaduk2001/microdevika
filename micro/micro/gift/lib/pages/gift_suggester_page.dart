import 'package:flutter/material.dart';
import 'dart:math';
import 'package:lottie/lottie.dart';

class GiftSuggesterPage extends StatefulWidget {
  const GiftSuggesterPage({super.key});

  @override
  State<GiftSuggesterPage> createState() => _GiftSuggesterPageState();
}

class _GiftSuggesterPageState extends State<GiftSuggesterPage> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  int? age;
  double? cost;
  String? occasion;
  String? giftSuggestion;
  bool _isLoading = false;

  // Updated list of occasions
  final List<String> occasions = [
    'Birthday',
    'Wedding',
    'Anniversary',
    'Graduation',
    'Diwali',
    'Raksha Bandhan',
    'House Warming',
    'Baby Shower',
    'Christmas',
    'New Year',
    'Engagement',
    'Other'
  ];

  // Updated gift categories with Indian context
  final Map<String, Map<String, Map<String, List<String>>>> gifts = {
    'Birthday': {
      'Male': {
        'low': [
          'Wallet',
          'Belt',
          'Books',
          'Traditional Kurta',
          'Sports Accessories',
          'Grooming Kit',
          'Phone Case',
          'Desk Accessories'
        ],
        'medium': [
          'Branded Clothes',
          'Smart Watch',
          'Bluetooth Earphones',
          'Premium Grooming Set',
          'Fitness Band',
          'Designer Wallet',
          'Sports Gear',
          'Premium Backpack'
        ],
        'high': [
          'iPhone',
          'Gaming Console',
          'Premium Laptop',
          'Designer Watch',
          'DSLR Camera',
          'iPad',
          'Premium Smartphone',
          'Golf Set'
        ]
      },
      'Female': {
        'low': [
          'Jewelry Box',
          'Scarf',
          'Books',
          'Traditional Dupatta',
          'Makeup Kit',
          'Accessories Set',
          'Phone Case',
          'Craft Supplies'
        ],
        'medium': [
          'Designer Ethnic Wear',
          'Smart Watch',
          'Perfume Set',
          'Handbag',
          'Fashion Jewelry Set',
          'Spa Voucher',
          'Premium Makeup Kit',
          'Fitness Tracker'
        ],
        'high': [
          'Diamond Jewelry',
          'Designer Lehenga',
          'Premium Laptop',
          'iPhone',
          'Premium Handbag',
          'iPad',
          'Designer Watch Set',
          'Premium Smartphone'
        ]
      },
      'Other': {
        'low': [
          'Books',
          'Personalized Items',
          'Gift Card',
          'Accessories',
          'Stationery Set',
          'Digital Subscriptions',
          'Phone Accessories',
          'Home Decor'
        ],
        'medium': [
          'Smart Devices',
          'Fashion Accessories',
          'Experience Vouchers',
          'Fitness Gear',
          'Premium Gadgets',
          'Hobby Supplies',
          'Entertainment Packages',
          'Wellness Products'
        ],
        'high': [
          'Premium Electronics',
          'Luxury Experiences',
          'High-end Gadgets',
          'Premium Subscriptions',
          'Travel Packages',
          'Professional Equipment',
          'Premium Smart Devices',
          'Luxury Accessories'
        ]
      }
    },
    'Wedding': {
      'low': {
        'Traditional Wall Decor': [],
        'Copper Kitchenware Set': [],
        'Premium Bedsheet Set': [], 
        'Designer Photo Frames': [],
        'Spiritual Idols': [],
        'Traditional Lamp Set': [],
        'Silver Coins': [],
      },
      'medium': {
        'Silver Utensils Set': [],
        'Premium Dinner Set': [],
        'Home Appliances': [],
        'Designer Saree': [],
        'Premium Watch': [],
        'Traditional Jewelry Set': [],
      },
      'high': {
        'Gold Jewelry': [],
        'Diamond Set': [],
        'Premium Electronics Set': [],
        'Luxury Watch': [],
        'Designer Lehenga': [],
        'Traditional Jewelry Set': [],
      }
    },
    'Anniversary': {
      'low': {
        'Personalized Photo Album': [],
        'Couple Watch Set': [],
        'Decorative Items': [],
        'Customized Cushions': [],
        'Scented Candle Set': [],
        'Wall Clock': [],
      },
      'medium': {
        'Smart Home Devices': [],
        'Premium Dinner Set': [],
        'Weekend Getaway Package': [],
        'Couple Spa Voucher': [],
        'Home Appliances': [],
      },
      'high': {
        'Diamond Jewelry': [],
        'Luxury Watch Set': [],
        'International Trip Package': [],
        'Premium Electronics': [],
        'Designer Furniture': [],
      }
    },
    'Diwali': {
      'low': {
        'Traditional Sweets Box': [],
        'Decorative Diyas': [],
        'Rangoli Set': [],
        'Dry Fruits Pack': [],
        'Spiritual Items': [],
        'LED Light Series': [],
        'Pooja Thali Set': [],
      },
      'medium': {
        'Silver Coins': [],
        'Premium Sweet Hamper': [],
        'Designer Ethnic Wear': [],
        'Home Decor Set': [],
        'Premium Dry Fruits Hamper': [],
        'Traditional Jewelry': [],
      },
      'high': {
        'Gold Coins': [],
        'Premium Electronics': [],
        'Luxury Gift Hamper': [],
        'Designer Ethnic Collection': [],
        'Premium Home Appliances': [],
      }
    },
    'Raksha Bandhan': {
      'low': {
        'Traditional Rakhi Set': [],
        'Sweet Box': [],
        'Spiritual Items': [],
        'Fashion Accessories': [],
        'Personalized Gifts': [],
      },
      'medium': {
        'Premium Watch': [],
        'Electronics Accessories': [],
        'Designer Clothes': [],
        'Gift Hamper': [],
        'Grooming Kit': [],
      },
      'high': {
        'Premium Gadgets': [],
        'Luxury Watch': [],
        'Premium Gift Set': [],
        'Designer Electronics': [],
        'Premium Fashion Items': [],
      }
    },
    'House Warming': {
      'low': {
        'Wall Decor': [],
        'Kitchen Essentials': [],
        'Indoor Plants': [],
        'Decorative Items': [],
        'Prayer Items': [],
      },
      'medium': {
        'Home Appliances': [],
        'Premium Decor Set': [],
        'Furniture Items': [],
        'Kitchen Appliances': [],
        'Smart Home Devices': [],
      },
      'high': {
        'Premium Electronics': [],
        'Luxury Furniture': [],
        'Smart Home System': [],
        'Premium Appliance Set': [],
        'Designer Decor Collection': [],
      }
    },
    'Baby Shower': {
      'low': {
        'Baby Care Kit': [],
        'Baby Clothes Set': [],
        'Toys': [],
        'Baby Bedding': [],
        'Feeding Essentials': [],
      },
      'medium': {
        'Premium Baby Care Set': [],
        'Baby Furniture': [],
        'Designer Baby Collection': [],
        'Baby Gear': [],
        'Educational Toys Set': [],
      },
      'high': {
        'Luxury Baby Furniture': [],
        'Premium Baby Wardrobe': [],
        'Baby Room Setup': [],
        'Premium Baby Gear Set': [],
        'Complete Baby Care Collection': [],
      }
    },
    'Christmas': {
      'Male': {
        'low': ['Holiday Decorations', 'Cozy Blanket', 'Gift Card'],
        'medium': ['Gaming Console', 'Smart Home Device', 'Designer Clothes'],
        'high': ['Premium Electronics', 'Luxury Vacation Package', 'High-end Jewelry']
      },
      'Female': {
        'low': ['Holiday Decorations', 'Cozy Blanket', 'Gift Card'],
        'medium': ['Gaming Console', 'Smart Home Device', 'Designer Clothes'],
        'high': ['Premium Electronics', 'Luxury Vacation Package', 'High-end Jewelry']
      },
      'Other': {
        'low': ['Holiday Decorations', 'Cozy Blanket', 'Gift Card'],
        'medium': ['Gaming Console', 'Smart Home Device', 'Designer Clothes'],
        'high': ['Premium Electronics', 'Luxury Vacation Package', 'High-end Jewelry']
      }
    },
    'New Year': {
      'Male': {
        'low': ['Decorative Items', 'Gift Card', 'Accessories'],
        'medium': ['Smart Home Device', 'Designer Clothes', 'Premium Perfume Set'],
        'high': ['Premium Electronics', 'Luxury Vacation Package', 'High-end Jewelry']
      },
      'Female': {
        'low': ['Decorative Items', 'Gift Card', 'Accessories'],
        'medium': ['Smart Home Device', 'Designer Clothes', 'Premium Perfume Set'],
        'high': ['Premium Electronics', 'Luxury Vacation Package', 'High-end Jewelry']
      },
      'Other': {
        'low': ['Decorative Items', 'Gift Card', 'Accessories'],
        'medium': ['Smart Home Device', 'Designer Clothes', 'Premium Perfume Set'],
        'high': ['Premium Electronics', 'Luxury Vacation Package', 'High-end Jewelry']
      }
    },
    'Engagement': {
      'Male': {
        'low': ['Traditional Sweets Box', 'Personalized Photo Frame', 'Accessories'],
        'medium': ['Branded Clothes', 'Smart Watch', 'Bluetooth Earphones'], 
        'high': ['Gold Jewelry', 'Diamond Set', 'Premium Electronics Set']
      },
      'Female': {
        'low': ['Traditional Sweets Box', 'Personalized Photo Frame', 'Accessories'],
        'medium': ['Branded Clothes', 'Smart Watch', 'Bluetooth Earphones'],
        'high': ['Gold Jewelry', 'Diamond Set', 'Premium Electronics Set']
      },
      'Other': {
        'low': ['Traditional Sweets Box', 'Personalized Photo Frame', 'Accessories'],
        'medium': ['Branded Clothes', 'Smart Watch', 'Bluetooth Earphones'],
        'high': ['Gold Jewelry', 'Diamond Set', 'Premium Electronics Set']
      }
    },
    'Other': {
      'Male': {
        'low': ['Gift Card', 'Books', 'Accessories'],
        'medium': ['Electronics', 'Experience Tickets', 'Fashion Items'], 
        'high': ['Premium Electronics', 'Luxury Items', 'Exclusive Experiences']
      },
      'Female': {
        'low': ['Gift Card', 'Books', 'Accessories'],
        'medium': ['Electronics', 'Experience Tickets', 'Fashion Items'],
        'high': ['Premium Electronics', 'Luxury Items', 'Exclusive Experiences']
      },
      'Other': {
        'low': ['Gift Card', 'Books', 'Accessories'], 
        'medium': ['Electronics', 'Experience Tickets', 'Fashion Items'],
        'high': ['Premium Electronics', 'Luxury Items', 'Exclusive Experiences']
      }
    }
  };

  String? gender;
  final List<String> genders = ['Male', 'Female', 'Other'];

  String _predictGift() {
    String priceRange;
    
    // Map budget ranges
    if (cost! < 1000) {
      priceRange = 'low';
    } else if (cost! < 10000) {
      priceRange = 'medium';
    } else {
      priceRange = 'high';
    }

    // Get the gift suggestions based on occasion
    if (occasion == 'Birthday' || occasion == 'Christmas' || occasion == 'New Year' || occasion == 'Engagement' || occasion == 'Other') {
      // These occasions have gender-specific gifts
      final possibleGifts = gifts[occasion!]![gender!]![priceRange]!;
      final random = Random();
      final selectedGift = possibleGifts[random.nextInt(possibleGifts.length)];
      
      return 'Based on the analysis:\n\n'
          'Suggested gift: $selectedGift\n\n'
          'For: $gender, Age: $age\n'
          'Budget: ₹${cost?.toStringAsFixed(2)}\n'
          'Occasion: $occasion';
    } else {
      // Other occasions have common gifts for all genders
      final possibleGifts = gifts[occasion!]![priceRange]!.keys.toList();
      final random = Random();
      final selectedGift = possibleGifts[random.nextInt(possibleGifts.length)];
      
      return 'Based on the analysis:\n\n'
          'Suggested gift: $selectedGift\n\n'
          'Budget: ₹${cost?.toStringAsFixed(2)}\n'
          'Occasion: $occasion';
    }
  }

  late AnimationController _animationController;
  bool _showResult = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() {
        _showResult = false;
        _isLoading = true;
      });
      
      // Play animation and show result after delay
      _animationController.forward(from: 0).then((_) {
        setState(() {
          giftSuggestion = _predictGift();
          _isLoading = false;
          _showResult = true;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gift Suggester'),
        elevation: 0,
        backgroundColor: Colors.pink[100],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.pink[100]!,
              Colors.white,
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Add gift animation at the top
                  Lottie.network(
                    'https://assets2.lottiefiles.com/packages/lf20_6e0qqtpa.json',
                    height: 200,
                    repeat: true,
                  ),
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          TextFormField(
                            decoration: InputDecoration(
                              labelText: 'Age',
                              hintText: 'Enter recipient\'s age (1-100)',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              prefixIcon: const Icon(Icons.cake),
                            ),
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter an age';
                              }
                              final age = int.tryParse(value);
                              if (age == null) {
                                return 'Please enter a valid number';
                              }
                              if (age < 1 || age > 100) {
                                return 'Age must be between 1 and 100';
                              }
                              return null;
                            },
                            onSaved: (value) => age = int.parse(value!),
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            decoration: InputDecoration(
                              labelText: 'Budget',
                              hintText: 'Enter your budget (min ₹100)',
                              prefixText: '₹ ',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              prefixIcon: const Icon(Icons.currency_rupee),
                            ),
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter a budget';
                              }
                              final budget = double.tryParse(value);
                              if (budget == null) {
                                return 'Please enter a valid amount';
                              }
                              if (budget < 100) {
                                return 'Budget must be at least ₹100';
                              }
                              return null;
                            },
                            onSaved: (value) => cost = double.parse(value!),
                          ),
                          const SizedBox(height: 16),
                          DropdownButtonFormField<String>(
                            decoration: InputDecoration(
                              labelText: 'Occasion',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              prefixIcon: const Icon(Icons.celebration),
                            ),
                            items: occasions.map((String occasion) {
                              return DropdownMenuItem(
                                value: occasion,
                                child: Text(occasion),
                              );
                            }).toList(),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please select an occasion';
                              }
                              return null;
                            },
                            onChanged: (String? newValue) {
                              setState(() {
                                occasion = newValue;
                              });
                            },
                          ),
                          const SizedBox(height: 16),
                          DropdownButtonFormField<String>(
                            decoration: InputDecoration(
                              labelText: 'Gender',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              prefixIcon: const Icon(Icons.person),
                            ),
                            items: genders.map((String gender) {
                              return DropdownMenuItem(
                                value: gender,
                                child: Text(gender),
                              );
                            }).toList(),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please select a gender';
                              }
                              return null;
                            },
                            onChanged: (String? newValue) {
                              setState(() {
                                gender = newValue;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink[400],
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'Get Gift Suggestion',
                            style: TextStyle(fontSize: 18),
                          ),
                  ),
                  const SizedBox(height: 24),
                  if (_isLoading)
                    Center(
                      child: Lottie.network(
                        'https://assets9.lottiefiles.com/packages/lf20_p8bfn5to.json',
                        height: 200,
                      ),
                    )
                  else if (giftSuggestion != null && _showResult)
                    AnimatedOpacity(
                      opacity: _showResult ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 500),
                      child: Card(
                        elevation: 8,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            children: [
                              Lottie.network(
                                'https://assets3.lottiefiles.com/packages/lf20_touohxv0.json',
                                height: 150,
                                repeat: false,
                              ),
                              Text(
                                giftSuggestion!,
                                style: Theme.of(context).textTheme.bodyLarge,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
