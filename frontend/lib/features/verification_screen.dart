import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../core/tokens.dart';
import '../data/app_state.dart';
import '../data/models.dart';
import '../widgets/attachments.dart';
import '../widgets/common.dart';

/// Hurudisha true kama amethibitishwa; vinginevyo humwelekeza kuthibitisha.
bool ensureVerified(BuildContext context) {
  if (AppScope.of(context).verified) return true;
  openPage(context, const VerificationScreen());
  return false;
}

class VerifyPrompt extends StatelessWidget {
  const VerifyPrompt(this.message, {super.key});
  final String message;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(Tw.s3),
    child: Panel(
      onTap: () => openPage(context, const VerificationScreen()),
      child: Row(
        children: [
          const IconBadge(Icons.verified_user_outlined, Tw.coral),
          const SizedBox(width: Tw.s3),
          Expanded(child: Text(message)),
          const Icon(Icons.chevron_right, color: Tw.slate400),
        ],
      ),
    ),
  );
}

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  Attachment? _idCard;

  Future<void> _pick() async {
    final files = await pickAttachments(context, idOnly: true);
    if (mounted && files.isNotEmpty) setState(() => _idCard = files.first);
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final user = state.user!;
    final idCard = _idCard;

    return Scaffold(
      appBar: AppBar(title: const Text('Thibitisha uanafunzi')),
      body: PageBody(
        maxWidth: 640,
        children: [
          Panel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.status.label,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: Tw.s2),
                Text(user.summary),
                Muted('Namba ya usajili: ${user.regNumber}'),
              ],
            ),
          ),
          if (user.status == VerificationStatus.unverified) ...[
            const Text(
              'Pakia picha au PDF ya kitambulisho cha chuo ambacho bado kinatumika.',
            ),
            const Muted('Kitaonwa na msimamizi tu, kwa ajili ya uhakiki.'),
            const SizedBox(height: Tw.s3),
            OutlinedButton.icon(
              onPressed: _pick,
              icon: const Icon(Icons.badge_outlined),
              label: const Text('Chagua kitambulisho'),
            ),
            if (idCard != null)
              AttachmentTile(
                idCard,
                onRemove: () => setState(() => _idCard = null),
              ),
            const SizedBox(height: Tw.s3),
            FilledButton(
              onPressed: idCard == null
                  ? null
                  : () => state.submitVerification(idCard),
              child: const Text('Tuma kwa uhakiki'),
            ),
          ],
          if (user.status == VerificationStatus.pending) ...[
            const Text(
              'Tumepokea kitambulisho chako. Subiri msimamizi akihakiki.',
            ),
            // Kitufe hiki hakionekani kwenye toleo la release.
            if (kDebugMode) ...[
              const SizedBox(height: Tw.s4),
              OutlinedButton(
                onPressed: state.approveForDemo,
                child: const Text('Onyesho: idhinisha sasa'),
              ),
            ],
          ],
          if (user.verified)
            const Text('Akaunti yako imethibitishwa. Unaweza kushiriki.'),
        ],
      ),
    );
  }
}
