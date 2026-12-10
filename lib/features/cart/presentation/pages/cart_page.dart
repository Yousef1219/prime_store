import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text.dart';
import '../../../../core/utils/feedback.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/prime_app_bar.dart';
import '../../../../core/widgets/prime_button.dart';
import '../../../../core/widgets/quantity_stepper.dart';
import '../../domain/entities/cart_item.dart';
import '../cubit/cart_cubit.dart';
import '../cubit/cart_state.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final _promoController = TextEditingController();

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            final summary = state.summary;
            return Column(
              children: [
                PrimeAppBar(
                  title: 'Shopping Bag',
                  actions: [
                    PrimeButton(
                      label: 'Add Items',
                      height: 36,
                      expand: false,
                      variant: PrimeButtonVariant.ghost,
                      onPressed: () => Navigator.of(context).pushNamed(
                        AppRoutes.products,
                        arguments: const {'title': 'All Products'},
                      ),
                    ),
                  ],
                ),
                Expanded(
                  child: summary.isEmpty
                      ? EmptyState(
                          icon: Icons.shopping_bag_outlined,
                          title: 'Your bag is empty',
                          message:
                              'Browse the store and add something you like.',
                          action: PrimeButton(
                            label: 'Start shopping',
                            expand: false,
                            onPressed: () => Navigator.of(context).pushNamed(
                              AppRoutes.products,
                              arguments: const {'title': 'All Products'},
                            ),
                          ),
                        )
                      : ListView(
                          padding: const EdgeInsets.fromLTRB(
                              Insets.page, 0, Insets.page, Insets.section),
                          children: [
                            for (final item in summary.items)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: _CartTile(item: item),
                              ),
                            const SizedBox(height: Insets.md),
                            _PromoField(controller: _promoController),
                            const SizedBox(height: Insets.md),
                            _SummaryCard(state: state),
                            const SizedBox(height: Insets.lg),
                            PrimeButton(
                              label:
                                  'Proceed to Checkout · ${Money.egp(summary.total)}',
                              arrow: true,
                              onPressed: () => _checkout(context, summary.total),
                            ),
                            const SizedBox(height: 8),
                            Center(
                              child: Text(
                                'Demo checkout · no payment is taken',
                                style: AppText.bodySm
                                    .copyWith(color: p.textMuted, fontSize: 11),
                              ),
                            ),
                          ],
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _checkout(BuildContext context, double total) async {
    final cart = context.read<CartCubit>();
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: context.palette.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) {
        final p = sheetContext.palette;
        return Padding(
          padding: const EdgeInsets.fromLTRB(
              Insets.page, Insets.section, Insets.page, Insets.section),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: p.primaryContainer,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.check_rounded, color: p.primary, size: 26),
              ),
              const SizedBox(height: Insets.lg),
              Text('Order placed',
                  style: AppText.displayMd.copyWith(color: p.textPrimary)),
              const SizedBox(height: 6),
              Text(
                '${Money.egp(total)} · delivery in 2 to 4 working days',
                style: AppText.body.copyWith(color: p.textSecondary),
              ),
              const SizedBox(height: Insets.xl),
              PrimeButton(
                label: 'Done',
                onPressed: () => Navigator.of(sheetContext).pop(),
              ),
            ],
          ),
        );
      },
    );
    if (!context.mounted) return;
    await cart.clear();
    cart.clearPromo();
    if (context.mounted) {
      Navigator.of(context).popUntil((route) => route.isFirst);
      showPrimeSnack(context, 'Order placed. Thank you.');
    }
  }
}

class _CartTile extends StatelessWidget {
  const _CartTile({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final product = item.product;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(Radii.lg),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(Radii.md),
            child: SizedBox(
              width: 72,
              height: 72,
              child: Image.asset(product.imagePath, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.brand.toUpperCase(),
                  style: AppText.monoLabel
                      .copyWith(color: p.textMuted, fontSize: 9),
                ),
                const SizedBox(height: 2),
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.titleSm.copyWith(color: p.textPrimary),
                ),
                const SizedBox(height: 2),
                Text(
                  product.colour,
                  style: AppText.bodySm.copyWith(
                      color: p.textMuted, fontSize: 11.5),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      Money.egp(item.lineTotal),
                      style: AppText.mono
                          .copyWith(color: p.textPrimary, fontSize: 13),
                    ),
                    const Spacer(),
                    QuantityStepper(
                      value: item.quantity,
                      compact: true,
                      onIncrement: () => context
                          .read<CartCubit>()
                          .updateQuantity(product.id, item.quantity + 1),
                      onDecrement: () => context
                          .read<CartCubit>()
                          .updateQuantity(product.id, item.quantity - 1),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: () => context.read<CartCubit>().remove(product.id),
            child: Icon(Icons.close_rounded, size: 16, color: p.textMuted),
          ),
        ],
      ),
    );
  }
}

class _PromoField extends StatelessWidget {
  const _PromoField({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(Radii.lg),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              style: AppText.body.copyWith(color: p.textPrimary),
              decoration: InputDecoration(
                isDense: true,
                filled: true,
                fillColor: p.surfaceContainer,
                hintText: 'Enter code e.g. PRIME10',
                hintStyle: AppText.bodySm.copyWith(color: p.textMuted),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(Radii.sm),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          PrimeButton(
            label: 'Apply',
            expand: false,
            height: 40,
            variant: PrimeButtonVariant.inverse,
            onPressed: () async {
              final ok = await context
                  .read<CartCubit>()
                  .applyPromo(controller.text);
              if (!context.mounted) return;
              showPrimeSnack(
                context,
                ok ? 'Promo code applied' : 'That code is not valid',
                success: ok,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.state});

  final CartState state;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final summary = state.summary;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(Radii.lg),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text('Payment Details',
                  style: AppText.titleSm.copyWith(color: p.textPrimary)),
              const Spacer(),
              Text(
                '${summary.itemCount} ITEMS',
                style:
                    AppText.monoLabel.copyWith(color: p.textMuted, fontSize: 9),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _SummaryRow(label: 'Items Subtotal', value: Money.egp(summary.subtotal)),
          if (summary.discount > 0)
            _SummaryRow(
              label: 'Promo (${state.promoCode})',
              value: '-${Money.egp(summary.discount)}',
              highlight: true,
            ),
          _SummaryRow(
            label: 'Delivery',
            value: summary.delivery == 0 ? 'FREE' : Money.egp(summary.delivery),
            highlight: summary.delivery == 0,
          ),
          _SummaryRow(label: 'VAT (14% included)', value: 'EGP 0'),
          const SizedBox(height: 10),
          Divider(color: p.outline, height: 1),
          const SizedBox(height: 10),
          Row(
            children: [
              Text('ACCEPTED',
                  style: AppText.monoLabel
                      .copyWith(color: p.textMuted, fontSize: 9)),
              const Spacer(),
              for (final card in const ['VISA', 'MC', 'COD'])
                Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      color: p.surfaceContainer,
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      card,
                      style: AppText.monoLabel.copyWith(
                          color: p.textSecondary, fontSize: 8.5),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('Press & Details',
                  style: AppText.bodySm.copyWith(
                      color: p.primary, fontWeight: FontWeight.w700)),
              Icon(Icons.chevron_right_rounded, size: 16, color: p.primary),
              const Spacer(),
              Text('ORDER TOTAL',
                  style: AppText.monoLabel
                      .copyWith(color: p.textMuted, fontSize: 9)),
            ],
          ),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              Money.egp(summary.total),
              style: AppText.mono
                  .copyWith(fontSize: 18, color: p.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        children: [
          Text(label,
              style: AppText.bodySm.copyWith(color: p.textSecondary)),
          const Spacer(),
          Text(
            value,
            style: AppText.monoSm.copyWith(
              color: highlight ? p.success : p.textPrimary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
