import 'package:flutter/material.dart';
import 'package:gnxtach/provider/api_service_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ProductScreenPage extends StatefulWidget {
  const ProductScreenPage({super.key});

  @override
  State<ProductScreenPage> createState() => _ProductScreenPageState();
}

class _ProductScreenPageState extends State<ProductScreenPage> {
  @override
  void initState() {
    super.initState();
    context.read<ApiServiceProvider>().fetchData();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ApiServiceProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Gnxtace Assessment',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: provider.productDetail.length,
              itemBuilder: (context, index) {
                final data = provider.productDetail[index];

                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () {
                      context.push('/detailscreen', extra: data);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // PRODUCT IMAGE
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              data.images?.isNotEmpty == true
                                  ? data.images![0]
                                  : '',
                              height: 50,
                              width: 80,
                              fit: BoxFit.cover,
                            ),
                          ),

                          const SizedBox(width: 12),

                          // PRODUCT DETAILS
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data.title ?? 'null',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                // PRICE
                                Text(
                                  '₹ ${data.price}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
