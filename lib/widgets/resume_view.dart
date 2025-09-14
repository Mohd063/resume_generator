// Update ResumeView widget
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:resume_generator/models/resume_model.dart';
import 'package:resume_generator/providers/theme_provider.dart';

class ResumeView extends ConsumerWidget {
  final ResumeModel resume;

  const ResumeView({super.key, required this.resume});

  // Section title
  Widget _sectionTitle(String title, double fontSize, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: TextStyle(
          fontSize: fontSize + 2,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }

  // Body text style
  TextStyle _bodyTextStyle(double fontSize, Color color) {
    return TextStyle(
      fontSize: fontSize,
      color: color,
      height: 1.4,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 400;
    
    // Adjust font size based on screen size
    final adjustedFontSize = isSmallScreen ? theme.fontSize * 0.9 : theme.fontSize;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isSmallScreen ? 12 : 16), // Responsive padding
      color: theme.backgroundColor,
      child: DefaultTextStyle(
        style: _bodyTextStyle(adjustedFontSize, theme.fontColor),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Name
            Center(
              child: Text(
                resume.name.isNotEmpty ? resume.name : 'No Name',
                style: TextStyle(
                  fontSize: adjustedFontSize + (isSmallScreen ? 6 : 8),
                  fontWeight: FontWeight.bold,
                  color: theme.fontColor,
                  
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Divider(thickness: 1),

            // Summary
            if (resume.summary.isNotEmpty) ...[
              _sectionTitle('Summary', adjustedFontSize, theme.fontColor),
              Text(resume.summary, style: _bodyTextStyle(adjustedFontSize, theme.fontColor)),
              const Divider(thickness: 1, height: 20),
            ],

            // Skills
            if (resume.skills.isNotEmpty) ...[
              _sectionTitle('Skills', adjustedFontSize, theme.fontColor),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: resume.skills
                    .map(
                      (skill) => Chip(
                        backgroundColor: theme.fontColor.withOpacity(0.1),
                        label: Text(
                          skill,
                          style: TextStyle(
                            fontSize: adjustedFontSize * 0.9,
                            color: theme.fontColor,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              const Divider(thickness: 1, height: 24),
            ],

            // Projects
            _sectionTitle('Projects', adjustedFontSize, theme.fontColor),
            if (resume.projects.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: resume.projects.map((project) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Project title
                        Text(
                          "• ${project.title}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: adjustedFontSize,
                          ),
                        ),
                        const SizedBox(height: 2),
                        // Project description
                        Text(
                          project.description,
                          style: _bodyTextStyle(adjustedFontSize, theme.fontColor),
                        ),
                        const SizedBox(height: 2),
                        // Project dates
                        Text(
                          "Duration: ${project.startDate} to ${project.endDate}",
                          style: TextStyle(
                            fontSize: adjustedFontSize * 0.85,
                            color: theme.fontColor.withOpacity(0.7),
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ),
                  );
                }).toList(),
              )
            else
              Text(
                'No projects added yet',
                style: _bodyTextStyle(adjustedFontSize, theme.fontColor.withOpacity(0.7)),
              ),
          ],
        ),
      ),
    );
  }
}