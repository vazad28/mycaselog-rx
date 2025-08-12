part of 'media_gallery_page.dart';

class GalleryFooter extends ConsumerStatefulWidget {
  const GalleryFooter({
    required this.onCommentSave,
    required this.onShare,
    required this.onRemove,
    super.key,
  });

  final void Function(MediaModel?) onCommentSave;
  final void Function(MediaModel?) onRemove;
  final void Function(MediaModel?) onShare;

  @override
  ConsumerState<GalleryFooter> createState() => _GalleryFooterState();
}

class _GalleryFooterState extends ConsumerState<GalleryFooter> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  late final ProviderSubscription<MediaModel?> _cancelListener;
  bool _hasFocus = false;

  @override
  void initState() {
    super.initState();

    _focusNode.addListener(() {
      setState(() => _hasFocus = _focusNode.hasFocus);
    });

    _cancelListener = ref.listenManual<MediaModel?>(
      currMediaModelProvider,
      (previous, next) {
        if (previous != next) {
          _controller.text = next?.comment ?? '';
        }
      },
    );
  }

  @override
  void dispose() {
    _cancelListener.close();
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final media = ref.watch(currMediaModelProvider);

    return SafeArea(
      minimum: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              focusNode: _focusNode,
              maxLines: null,
              decoration: const InputDecoration(
                hintText: 'comment',
                border: InputBorder.none,
              ),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          if (_hasFocus)
            IconButton(
              icon: const Icon(Icons.send),
              onPressed: () => widget.onCommentSave(media),
            )
          else ...[
            IconButton(
              icon: const Icon(Icons.share),
              onPressed: () => widget.onShare(media),
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () async {
                final confirmed = await context.showConfirmDialog(
                  S.of(context).contentHardDeleteWarning,
                );
                if (confirmed) widget.onRemove(media);
              },
            ),
          ],
        ],
      ),
    );
  }
}
