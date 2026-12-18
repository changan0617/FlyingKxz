# 来源与变更记录

本分支由 changan0617 修改和维护。以下链接标明代码来源，便于比对修改和追溯版权。

- [翔工作室矿小助 1.4.10](https://github.com/cumtflyingstudio/FlyingKxz-1.4.10/tree/e756f334f5b4bc775fa8d7e9007d06748b3e90d3) 为本仓库的 GitHub 分叉来源。
- [后续公开代码基线](https://github.com/VaIOReTto1/FlyingKxz/tree/c4c9de5a96ba8e3c9850da34f4acf895697ad488) 包含 1.4.10 之后的上游提交。保留这些提交及作者信息。
- 原 README 和版权声明保存在 README.upstream.md。根目录 LICENSE 与上述两处的 Apache-2.0 许可文本一致。依赖和第三方组件保留各自许可。

## 独立版本 1.6.35

自上述后续基线起，修改了 Android 应用标识及构建配置、校园服务和教务导入、课程编辑与删除、主题导航、个人设置与关于页面。补充了自动化测试、签名规则样例和历史变更说明。增加了个人介绍与头像，替换了默认背景，新增青蓝背景。公开副本统一了 model 导入路径大小写，并移除了本机 Flutter 路径。

下列清单由 Git 对比上述后续基线生成。M 为修改，A 为新增，D 为删除，R 为移动。生成文件和二进制资源的变更也列在此处。

~~~text
M	.gitignore
A	CHANGES.md
M	README.md
A	README.upstream.md
M	android/app/build.gradle
M	android/app/src/debug/AndroidManifest.xml
M	android/app/src/main/AndroidManifest.xml
R081	android/app/src/main/java/com/atcumt/kxz/MainActivity.java	android/app/src/main/java/com/atcumt/kdz/MainActivity.java
M	android/app/src/profile/AndroidManifest.xml
M	android/build.gradle
M	android/gradle.properties
M	android/settings.gradle
A	docs/flow-1.6.13.md
A	docs/flow-1.6.14.md
A	docs/flow-1.6.18.md
A	docs/flow-1.6.19.md
A	docs/flow-1.6.20.md
A	docs/flow-1.6.21.md
A	docs/flow-1.6.22.md
M	images/background.png
A	images/background_aqua_ribbon.webp
A	images/volunteer_fca.jpg
M	lib/cumt/aes_parser.dart
M	lib/cumt/cumt.dart
M	lib/cumt/cumt_format.dart
A	lib/cumt/service_rules.dart
M	lib/main.dart
M	lib/model/global.dart
M	lib/model/prefs.dart
M	lib/pages/app_upgrade.dart
M	lib/pages/background/background_provider.dart
M	lib/pages/login_page.dart
M	lib/pages/navigator_page.dart
M	lib/pages/navigator_page_child/course_table/components/add_components/course_add_view.dart
A	lib/pages/navigator_page_child/course_table/components/add_components/course_grid_selector.dart
M	lib/pages/navigator_page_child/course_table/components/add_components/lessonWeekNum_picker.dart
M	lib/pages/navigator_page_child/course_table/components/add_components/weekList_picker.dart
M	lib/pages/navigator_page_child/course_table/components/back_curWeek.dart
M	lib/pages/navigator_page_child/course_table/components/course_table_child.dart
M	lib/pages/navigator_page_child/course_table/components/import_course/import_page.dart
M	lib/pages/navigator_page_child/course_table/components/import_course/import_selector.dart
M	lib/pages/navigator_page_child/course_table/components/import_course/import_selector_new.dart
M	lib/pages/navigator_page_child/course_table/components/output_ics/ics_data.dart
M	lib/pages/navigator_page_child/course_table/components/output_ics/output_ics_help_page.dart
M	lib/pages/navigator_page_child/course_table/components/output_ics/output_ics_page.dart
M	lib/pages/navigator_page_child/course_table/components/point_components/point_array.dart
M	lib/pages/navigator_page_child/course_table/components/point_components/point_main.dart
M	lib/pages/navigator_page_child/course_table/components/point_components/point_matrix.dart
M	lib/pages/navigator_page_child/course_table/course_page.dart
A	lib/pages/navigator_page_child/course_table/utils/course_blocks.dart
M	lib/pages/navigator_page_child/course_table/utils/course_color.dart
M	lib/pages/navigator_page_child/course_table/utils/course_data.dart
M	lib/pages/navigator_page_child/course_table/utils/course_provider.dart
M	lib/pages/navigator_page_child/diy_page.dart
M	lib/pages/navigator_page_child/diy_page_child/book/detail/detail_page.dart
M	lib/pages/navigator_page_child/diy_page_child/book/new_book_page.dart
M	lib/pages/navigator_page_child/diy_page_child/book/search/model.dart
M	lib/pages/navigator_page_child/diy_page_child/book/spider.dart
M	lib/pages/navigator_page_child/diy_page_child/book/tabviews/loan/loan_model.dart
M	lib/pages/navigator_page_child/diy_page_child/book/tabviews/loan/loan_page.dart
M	lib/pages/navigator_page_child/diy_page_child/bus/bus_img_page.dart
M	lib/pages/navigator_page_child/diy_page_child/bus/bus_page.dart
M	lib/pages/navigator_page_child/diy_page_child/calendar/school_calendar_page.dart
M	lib/pages/navigator_page_child/diy_page_child/exam/exam_add_page.dart
M	lib/pages/navigator_page_child/diy_page_child/exam/exam_data.dart
M	lib/pages/navigator_page_child/diy_page_child/exam/exam_page.dart
M	lib/pages/navigator_page_child/diy_page_child/score/new/import_score_new_page.dart
M	lib/pages/navigator_page_child/diy_page_child/score/new/score_new_page.dart
A	lib/pages/navigator_page_child/diy_page_child/score/new/score_pager.dart
M	lib/pages/navigator_page_child/diy_page_child/score/old/score_map.dart
M	lib/pages/navigator_page_child/diy_page_child/score/old/score_page.dart
M	lib/pages/navigator_page_child/myself_page.dart
M	lib/pages/navigator_page_child/myself_page_child/aboutus/about_detail.dart
M	lib/pages/navigator_page_child/myself_page_child/aboutus/about_page.dart
M	lib/pages/navigator_page_child/myself_page_child/aboutus/components/received_message_screen.dart
M	lib/pages/navigator_page_child/myself_page_child/aboutus/model/detail_info.dart
M	lib/pages/navigator_page_child/myself_page_child/aboutus/model/link_card.dart
A	lib/pages/navigator_page_child/myself_page_child/accounts.dart
M	lib/pages/navigator_page_child/myself_page_child/balance/balance_page.dart
M	lib/pages/navigator_page_child/myself_page_child/balance/provider.dart
M	lib/pages/navigator_page_child/myself_page_child/components/preview_view.dart
M	lib/pages/navigator_page_child/myself_page_child/cumt_login/components/state_text.dart
M	lib/pages/navigator_page_child/myself_page_child/cumt_login/cumtLogin_help_page.dart
M	lib/pages/navigator_page_child/myself_page_child/cumt_login/cumtLogin_view.dart
M	lib/pages/navigator_page_child/myself_page_child/cumt_login/util/account.dart
M	lib/pages/navigator_page_child/myself_page_child/cumt_login/util/login.dart
M	lib/pages/navigator_page_child/myself_page_child/invite_page.dart
A	lib/pages/navigator_page_child/myself_page_child/power/campus.dart
M	lib/pages/navigator_page_child/myself_page_child/power/power_charge_page.dart
M	lib/pages/navigator_page_child/myself_page_child/power/power_page.dart
M	lib/pages/navigator_page_child/myself_page_child/power/utils/provider.dart
M	lib/pages/privacy.dart
M	lib/ui/container.dart
A	lib/ui/jw_login.dart
A	lib/ui/navigator_liquid.dart
A	lib/ui/soft_glass.dart
M	lib/ui/theme.dart
M	lib/ui/webview_inapp.dart
M	lib/util/logger/log.dart
M	lib/util/network/network.dart
M	macos/Flutter/GeneratedPluginRegistrant.swift
M	pubspec.lock
M	pubspec.yaml
A	test/course_delete_test.dart
A	test/course_optional_fields_test.dart
A	test/fixtures/jw-live.json
A	test/fixtures/rules-check.json
A	test/flow_upgrade_test.dart
A	test/jw_login_test.dart
A	test/jw_login_web.cjs
A	test/navigator_liquid_test.dart
A	test/picker_test.dart
A	test/review_dates_test.dart
A	test/review_exam_test.dart
A	test/review_grid_test.dart
A	test/review_group_test.dart
A	test/review_harness.dart
A	test/review_log_test.dart
A	test/review_login_test.dart
A	test/review_nav_test.dart
A	test/review_resume_test.dart
A	test/review_route_test.dart
A	test/review_week_test.dart
A	test/service_rules_test.dart
A	test/soft_glass_test.dart
M	test/widget_test.dart
~~~
