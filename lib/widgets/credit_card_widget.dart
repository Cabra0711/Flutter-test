import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CreditCardWidget extends StatelessWidget {
  final String holderName;
  final String accountName;
  final String cardNumber;
  final String balance;
  final String expiry;
  final bool showBalance;

  const CreditCardWidget({
    super.key,
    required this.holderName,
    this.accountName = 'Amazon Platinium',
    this.cardNumber = '4756 •••• •••• 9018',
    this.balance = '\$3.469,52',
    this.expiry = '12 / 26',
    this.showBalance = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 210,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryLight, AppColors.primaryDark],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryLight.withOpacity(0.4),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Red bottom line
          Positioned(
            bottom: -24,
            left: -24,
            right: -24,
            child: Container(
              height: 5,
              decoration: const BoxDecoration(
                color: AppColors.danger,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
              ),
            ),
          ),
          // Card content
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (showBalance)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Balance',
                          style: TextStyle(
                              color: AppColors.white.withOpacity(0.65),
                              fontSize: 13),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          balance,
                          style: const TextStyle(
                            color: AppColors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.credit_card_rounded,
                          color: AppColors.white, size: 26),
                    ),
                  ],
                )
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CARD HOLDER',
                          style: TextStyle(
                              color: AppColors.white.withOpacity(0.6),
                              fontSize: 11,
                              letterSpacing: 1,
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          holderName,
                          style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    Stack(
                      children: [
                        Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                                color: AppColors.white.withOpacity(0.4),
                                shape: BoxShape.circle)),
                        Padding(
                          padding: const EdgeInsets.only(left: 18),
                          child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                  color: AppColors.white.withOpacity(0.2),
                                  shape: BoxShape.circle)),
                        ),
                      ],
                    ),
                  ],
                ),
              Text(
                showBalance ? cardNumber : '••••  ••••  ••••  8824',
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 18,
                  letterSpacing: 3,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (showBalance)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('CARD HOLDER',
                            style: TextStyle(
                                color: AppColors.white.withOpacity(0.6),
                                fontSize: 10,
                                letterSpacing: 1,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 2),
                        Text(holderName,
                            style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold)),
                      ],
                    )
                  else
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('EXPIRY',
                            style: TextStyle(
                                color: AppColors.white.withOpacity(0.5),
                                fontSize: 10,
                                letterSpacing: 1,
                                fontWeight: FontWeight.bold)),
                        const SizedBox(height: 2),
                        Text(expiry,
                            style: const TextStyle(
                                color: AppColors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w500)),
                      ],
                    ),
                  Text(
                    showBalance ? accountName : 'MULTICOINS',
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
