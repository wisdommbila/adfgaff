import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/providers/media_upload_models.dart';
import 'package:twogeda/widgets/custom_text_form_field.dart';
import 'package:provider/provider.dart';

class JobScreen extends StatefulWidget {
  const JobScreen({
    super.key,
    this.onEdit = false,
    this.jobDetails,
  });
  final bool onEdit;
  final Map<String, dynamic>? jobDetails;
  @override
  State<JobScreen> createState() => _JobScreenState();
}

class _JobScreenState extends State<JobScreen> {
  final TextEditingController jobTitleCont = TextEditingController();
  final TextEditingController companyNameCont = TextEditingController();
  final TextEditingController minSalaryCont = TextEditingController();
  final TextEditingController maxSalaryCont = TextEditingController();
  final TextEditingController locationCont = TextEditingController();
  final TextEditingController periodCont = TextEditingController();
  final TextEditingController jobDescriptionCont = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    if (widget.onEdit) {
      jobTitleCont.text = widget.jobDetails?['job_title'] ?? '';
      companyNameCont.text = widget.jobDetails?['company_name'] ?? '';
      minSalaryCont.text = '${widget.jobDetails?['min_salary'] ?? ''}';
      maxSalaryCont.text = '${widget.jobDetails?['max_salary'] ?? ''}';
      locationCont.text = widget.jobDetails?['location'] ?? '';
      periodCont.text = '${widget.jobDetails?['period'] ?? ''}';
      jobDescriptionCont.text = widget.jobDetails?['job_description'] ?? '';
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close),
          color: appTheme.black900,
        ),
        elevation: 3.0,
      ),
      body: Container(
        color: appTheme.whiteA700,
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tell us who you\'re hiring',
                style: theme.textTheme.titleLarge,
              ),
              SizedBox(
                height: 40.v,
              ),
              CustomTextFormField(
                labelText: 'Job title*',
                controller: jobTitleCont,
              ),
              SizedBox(
                height: 15.v,
              ),
              CustomTextFormField(
                labelText: 'Company name*',
                controller: companyNameCont,
              ),
              SizedBox(
                height: 15.v,
              ),
              CustomTextFormField(
                labelText: 'Min salary',
                controller: minSalaryCont,
                textInputType: TextInputType.number,
              ),
              SizedBox(
                height: 15.v,
              ),
              CustomTextFormField(
                labelText: 'Max Salary',
                controller: maxSalaryCont,
                textInputType: TextInputType.number,
              ),
              SizedBox(
                height: 15.v,
              ),
              CustomTextFormField(
                labelText: 'Location',
                controller: locationCont,
              ),
              SizedBox(
                height: 15.v,
              ),
              CustomTextFormField(
                labelText: 'Expires in...(days)',
                controller: periodCont,
              ),
              SizedBox(
                height: 15.v,
              ),
              CustomTextFormField(
                labelText: 'Job description',
                controller: jobDescriptionCont,
                maxLines: 4,
              ),
              SizedBox(
                height: 20.v,
              ),
              CustomElevatedButton(
                onPressed: () {
                  Map<String, dynamic> jobDetails = {
                    'job_title': jobTitleCont.text,
                    'company_name': companyNameCont.text,
                    'min_salary': int.parse(minSalaryCont.text.isNotEmpty
                        ? minSalaryCont.text
                        : '0'),
                    "max_salary": int.parse(maxSalaryCont.text.isNotEmpty
                        ? maxSalaryCont.text
                        : '0'),
                    "location": locationCont.text,
                    "period": int.parse(
                        periodCont.text.isNotEmpty ? periodCont.text : '0'),
                    "job_description": jobDescriptionCont.text,
                  };
                  Provider.of<MediaUploadModel>(context, listen: false)
                      .addJobDetails(jobDetails);
                  Navigator.pop(context);
                },
                height: 58.v,
                text: "Save",
                margin: EdgeInsets.only(right: 6.h),
                buttonStyle: CustomButtonStyles.fillPrimaryTL29,
                buttonTextStyle: theme.textTheme.bodyLarge!.copyWith(
                  color: appTheme.whiteA700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
