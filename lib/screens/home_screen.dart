import 'package:flutter/material.dart';
import '../extension/nav.dart';
import 'episode_details_screen.dart';
import '../core/colors.dart';
import '../models/episode_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Episode> episodes = [
      Episode(
        title: "مجال الأمن السيبراني",
        imageUrl: "https://img.youtube.com/vi/m_6NQZokL2g/0.jpg",
        youtubeUrl: "https://youtu.be/m_6NQZokL2g",
        description:
           "في هذه الحلقة، تعرفنا على خطوات بدء رحلة الأمن السيبراني، وفهمنا أهم التخصصات داخل المجال، ولماذا يُشبه بحرًا من الفرص والشهادات المهنية التي يمكن اكتسابها",
      ),
      Episode(
        title: "مجال الروبوتات",
        imageUrl: "https://img.youtube.com/vi/zTpYkM5eLsc/0.jpg",
        youtubeUrl: "https://youtu.be/zTpYkM5eLsc",
        description:
            "ناقشنا تجربة معاذ في نادي الروبوتكس، أساسيات الروبوتات، وأهمية المعسكرات العملية في تطوير المهارات الهندسية والتقنية للطلاب",
      ),
      Episode(
        title: " القدرات والتحصيلي؟",
        imageUrl: "https://img.youtube.com/vi/QZ-UDZEbEI8/0.jpg",
        youtubeUrl: "https://youtu.be/QZ-UDZEbEI8",
        description:
           "أسرار التفوق في القدرات والتحصيلي: تجربة واقعية، أخطاء شائعة، وطرق رفع الدرجة بذكاء",
      ),
      Episode(
        title: "مجال تطوير التطبيقات",
        imageUrl: "https://img.youtube.com/vi/0NyCz4OEyZ4/0.jpg",
        youtubeUrl: "https://youtu.be/0NyCz4OEyZ4",
        description:
            "تجربة تطوير التطبيقات: كيف تبني مهاراتك التقنية وتصنع فارقًا في المجال التقني",
      ),
      Episode(
        title: "مجال الذكاء الاصطناعي",
        imageUrl: "https://img.youtube.com/vi/Ass51qJ51qY/0.jpg",
        youtubeUrl: "https://youtu.be/Ass51qJ51qY",
        description:
            "تجربة الذكاء الاصطناعي: كيف تبني مهاراتك التقنية وتصنع فارقًا في المجال التقني؟",
      ),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("بودكاست عزبة"),
        backgroundColor: AppColors.primary,
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: episodes.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.68,
          ),
          itemBuilder: (context, index) {
            final ep = episodes[index];

            return GestureDetector(
              onTap: () {
                context.push(EpisodeDetailsScreen(episode: ep));
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16)),
                      child: Image.network(
                        ep.imageUrl,
                        height: 130,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),

                    const SizedBox(height: 8),

                 
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        ep.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),

                    const SizedBox(height: 6),

            
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        ep.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade700,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),

                    const Spacer(),

         
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary, 
                          minimumSize: const Size(double.infinity, 36),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: Text(ep.title),
                              content: Text(ep.description),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text(
                                    "إغلاق",
                                    style: TextStyle(color: Colors.black),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                        child: const Text(
                          "ملخص الحلقة",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
