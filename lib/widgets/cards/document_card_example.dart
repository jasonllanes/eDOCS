import 'package:flutter/material.dart';
import 'package:eTemplatePad/app/config/images.config.dart';
import 'package:eTemplatePad/widgets/cards/document.card.dart';

class DocumentCardExample extends StatelessWidget {
  const DocumentCardExample({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Document Cards')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            DocumentCard(
              title: 'Sample Documents 1',
              description: 'Sample Description limit 30 letters',
              documentIcon: ImagesConfig.dict_logo,
              isTemplate: true,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Document tapped!')),
                );
              },
              onShare: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Share pressed!')));
              },
              onCopy: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Copy link pressed!')),
                );
              },
            ),

            DocumentCard(
              title: 'Project Proposal',
              description: 'Final draft for the client meeting',
              onTap: () {},
              onShare: () {},
              onCopy: () {},
            ),

            DocumentCard(
              title: 'Meeting Notes',
              description: 'Weekly team sync notes and action items',
              isTemplate: true,
              onTap: () {},
              onShare: () {},
              onCopy: () {},
            ),
          ],
        ),
      ),
    );
  }
}
