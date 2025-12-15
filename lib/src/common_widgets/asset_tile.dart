import 'package:flutter/material.dart';
import 'package:invest_suite/src/constants/app_sizes.dart';
import 'package:invest_suite/src/theme/palette.dart';

import '../proto/portfolio.pb.dart';
import 'asset_presentation.dart';

class AssetTile extends StatelessWidget {
  const AssetTile({super.key, required this.asset});

  final Asset asset;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        isThreeLine: true,
        dense: true,
        visualDensity: const VisualDensity(vertical: -1),
        contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        leading: CircleAvatar(
          backgroundColor: Theme.of(
            context,
          ).colorScheme.secondary.withOpacity(0.1),
          child: Icon(
            iconForAsset(asset),
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        title: Text(asset.name, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(
          asset.symbol,
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: Palette.muted),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              '\$${asset.price.toStringAsFixed(2)}',
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            gapW8,
            Chip(
              padding: EdgeInsets.zero,
              label: Text(changeLabelForAsset(asset)),
              labelStyle: Theme.of(
                context,
              )
                  .textTheme
                  .labelSmall
                  ?.copyWith(color: changeColorForAsset(asset)),
              backgroundColor: changeColorForAsset(asset).withOpacity(0.12),
            ),
          ],
        ),
      ),
    );
  }
}
