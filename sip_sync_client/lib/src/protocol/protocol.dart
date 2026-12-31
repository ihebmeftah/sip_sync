/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:sip_sync_client/src/protocol/buildings/dtos/country_building_stat.dart'
    as _iebf7xye;
import 'package:sip_sync_client/src/protocol/discovery/dtos/place_hit.dart'
    as _ijgfn5qw;
import 'package:sip_sync_client/src/protocol/menu/dtos/article_composition_view.dart'
    as _ier7rmyd;
import 'package:sip_sync_client/src/protocol/menu/dtos/menu_article_view.dart'
    as _i8rrzffs;
import 'package:sip_sync_client/src/protocol/packs/dtos/pack_public_view.dart'
    as _ir1kads3;
import 'package:sip_sync_client/src/protocol/reservations/dtos/reservation_customer_match.dart'
    as _io69v53p;
import 'package:sip_sync_client/src/protocol/reservations/dtos/reservation_view.dart'
    as _ixub33vy;
import 'package:sip_sync_client/src/protocol/tables/dtos/venue_table_view.dart'
    as _ihz72ioq;

import 'auth/dtos/account_error_code.dart' as _ipvvun4w;
import 'auth/dtos/account_exception.dart' as _ivr1zpxc;
import 'auth/dtos/actor_type.dart' as _ik5d360v;
import 'auth/dtos/auth_token_result.dart' as _ihcr17cc;
import 'auth/dtos/change_password_request.dart' as _iavw4tqb;
import 'auth/dtos/customer_session_view.dart' as _ith71up9;
import 'auth/dtos/email_login_request.dart' as _ibcfczkm;
import 'auth/dtos/email_register_create.dart' as _iokpa1pa;
import 'auth/dtos/employee_create.dart' as _iubn3z7h;
import 'auth/dtos/employee_page.dart' as _iish3ytj;
import 'auth/dtos/employee_session_view.dart' as _i5opmp1h;
import 'auth/dtos/employee_update.dart' as _i08axu9z;
import 'auth/dtos/employee_view.dart' as _inacnd8t;
import 'auth/dtos/owner_session_view.dart' as _isqlfqk2;
import 'auth/dtos/password_reset_confirm.dart' as _i9u54egm;
import 'auth/dtos/password_reset_request.dart' as _in4l34z2;
import 'auth/dtos/password_reset_request_result.dart' as _ixrmg4rs;
import 'auth/dtos/platform_person_page.dart' as _i299iuwl;
import 'auth/dtos/platform_person_view.dart' as _im0nv2xr;
import 'auth/dtos/profile_update.dart' as _iul4y12k;
import 'auth/dtos/super_admin_create.dart' as _ieisqlnm;
import 'auth/dtos/super_admin_page.dart' as _iwurmzek;
import 'auth/dtos/super_admin_session_view.dart' as _i4itilxd;
import 'auth/dtos/super_admin_update.dart' as _iccfx1hz;
import 'auth/dtos/super_admin_view.dart' as _ima36n4q;
import 'auth/dtos/username_login_request.dart' as _i4npd3dl;
import 'buildings/dtos/admin_building_detail.dart' as _imz5zx1p;
import 'buildings/dtos/admin_building_page.dart' as _i2fmmvbz;
import 'buildings/dtos/admin_building_view.dart' as _ig4j3dzf;
import 'buildings/dtos/building_create.dart' as _i8mj84pm;
import 'buildings/dtos/building_error_code.dart' as _ip56joo9;
import 'buildings/dtos/building_exception.dart' as _ihbyyehn;
import 'buildings/dtos/building_page.dart' as _istreh1i;
import 'buildings/dtos/building_update.dart' as _irbupqdx;
import 'buildings/dtos/building_view.dart' as _i9ph7g7s;
import 'buildings/dtos/country_building_stat.dart' as _i92kzdia;
import 'buildings/dtos/strict_mode_step.dart' as _i70klpnb;
import 'cash_register/cash_register_status.dart' as _iaxenp5f;
import 'cash_register/dtos/cash_register_error_code.dart' as _i0y3mhs7;
import 'cash_register/dtos/cash_register_exception.dart' as _is7gj7rh;
import 'cash_register/dtos/cash_register_page.dart' as _iyf5p5aa;
import 'cash_register/dtos/cash_register_session_view.dart' as _iizck86t;
import 'dashboard/dtos/dashboard_summary.dart' as _ie6zmm67;
import 'discovery/dtos/customer_article_preview.dart' as _ipvj66ag;
import 'discovery/dtos/customer_category_preview.dart' as _ia0qwq20;
import 'discovery/dtos/customer_menu.dart' as _i6g8xgrj;
import 'discovery/dtos/customer_menu_section.dart' as _i15x0mxo;
import 'discovery/dtos/customer_seated_table.dart' as _i6iqxieg;
import 'discovery/dtos/customer_table_preview.dart' as _iga4xgem;
import 'discovery/dtos/customer_venue_card.dart' as _irx49b3p;
import 'discovery/dtos/customer_venue_detail.dart' as _i7jvptbt;
import 'discovery/dtos/customer_venue_page.dart' as _ifmn6pnl;
import 'discovery/dtos/place_error_code.dart' as _id14pl4h;
import 'discovery/dtos/place_exception.dart' as _i3rwc79w;
import 'discovery/dtos/place_hit.dart' as _irmybich;
import 'employee_access/dtos/employee_access_create.dart' as _izbvctbv;
import 'employee_access/dtos/employee_access_error_code.dart' as _ixnbpcjj;
import 'employee_access/dtos/employee_access_exception.dart' as _ilz0jt85;
import 'employee_access/dtos/employee_access_page.dart' as _ibeoku4h;
import 'employee_access/dtos/employee_access_update.dart' as _ifygdwz2;
import 'employee_access/dtos/employee_access_view.dart' as _i8t0l2jw;
import 'menu/dtos/article_composition_create.dart' as _i6nq3709;
import 'menu/dtos/article_composition_error_code.dart' as _ibkg9l4z;
import 'menu/dtos/article_composition_exception.dart' as _if82n88l;
import 'menu/dtos/article_composition_update.dart' as _ixk584py;
import 'menu/dtos/article_composition_view.dart' as _ibgf2aer;
import 'menu/dtos/ingredient_create.dart' as _ii1yylu5;
import 'menu/dtos/ingredient_error_code.dart' as _i7okswdu;
import 'menu/dtos/ingredient_exception.dart' as _i6yqbuhf;
import 'menu/dtos/ingredient_page.dart' as _ibw9d571;
import 'menu/dtos/ingredient_restock.dart' as _i1tfcnyz;
import 'menu/dtos/ingredient_view.dart' as _i8smn6k1;
import 'menu/dtos/menu_article_create.dart' as _ilqdzk9u;
import 'menu/dtos/menu_article_error_code.dart' as _i5kcaxik;
import 'menu/dtos/menu_article_exception.dart' as _i2u77dvq;
import 'menu/dtos/menu_article_update.dart' as _i0z96yjp;
import 'menu/dtos/menu_article_view.dart' as _in0m6e44;
import 'menu/dtos/menu_category_create.dart' as _i3y2wlpl;
import 'menu/dtos/menu_category_error_code.dart' as _if8o71j1;
import 'menu/dtos/menu_category_exception.dart' as _idwl0wi8;
import 'menu/dtos/menu_category_page.dart' as _imphhgkl;
import 'menu/dtos/menu_category_update.dart' as _iu0xgttg;
import 'menu/dtos/menu_category_view.dart' as _igs74mgr;
import 'menu/dtos/units_type.dart' as _ipcoxh71;
import 'notifications/dtos/app_notification_kind.dart' as _i9dekkgn;
import 'notifications/dtos/app_notification_page.dart' as _ija5hfle;
import 'notifications/dtos/app_notification_view.dart' as _i9qqazvn;
import 'notifications/dtos/notification_error_code.dart' as _iyh8oqag;
import 'notifications/dtos/notification_exception.dart' as _ijg4tb97;
import 'orders/dtos/customer_order_append.dart' as _iq3ckjf2;
import 'orders/dtos/customer_order_item.dart' as _i8sd1sxe;
import 'orders/dtos/customer_order_line.dart' as _ibdj4rsl;
import 'orders/dtos/customer_order_live.dart' as _icbofyty;
import 'orders/dtos/customer_order_page.dart' as _i19z85bh;
import 'orders/dtos/customer_order_place.dart' as _ilng8y1i;
import 'orders/dtos/customer_order_summary.dart' as _ipj20c5x;
import 'orders/dtos/customer_order_view.dart' as _iw1gx7eb;
import 'orders/dtos/order_actor_view.dart' as _ic5jn53k;
import 'orders/dtos/order_add_items.dart' as _iqdnv1pi;
import 'orders/dtos/order_board_event.dart' as _i0e52r5d;
import 'orders/dtos/order_board_event_kind.dart' as _iavokc7u;
import 'orders/dtos/order_cancellation_reason.dart' as _iwctrinv;
import 'orders/dtos/order_create.dart' as _iwmhqcsn;
import 'orders/dtos/order_error_code.dart' as _iepprhv5;
import 'orders/dtos/order_exception.dart' as _iumotmt8;
import 'orders/dtos/order_item_create_line.dart' as _ihzk2s8h;
import 'orders/dtos/order_item_status.dart' as _ihsl512g;
import 'orders/dtos/order_item_status_update.dart' as _i8vmkag3;
import 'orders/dtos/order_item_view.dart' as _in19xqkp;
import 'orders/dtos/order_page.dart' as _iyracxy5;
import 'orders/dtos/order_status.dart' as _iaqxrbm9;
import 'orders/dtos/order_view.dart' as _i5x25q0s;
import 'packs/dtos/building_pack_assignment_view.dart' as _imgn43b3;
import 'packs/dtos/building_pack_end_reason.dart' as _i48cxm1k;
import 'packs/dtos/building_pack_view.dart' as _inombaek;
import 'packs/dtos/pack_billing_period.dart' as _ilfxay8b;
import 'packs/dtos/pack_capabilities.dart' as _it41yevh;
import 'packs/dtos/pack_create.dart' as _i8zaxiah;
import 'packs/dtos/pack_error_code.dart' as _iop7u0ua;
import 'packs/dtos/pack_exception.dart' as _i2wkabnn;
import 'packs/dtos/pack_feature.dart' as _iujtn9zd;
import 'packs/dtos/pack_page.dart' as _i5b0y4d5;
import 'packs/dtos/pack_public_view.dart' as _iprelrqf;
import 'packs/dtos/pack_update.dart' as _icf9vjmf;
import 'packs/dtos/pack_view.dart' as _ix8hsdo0;
import 'reservations/dtos/customer_reservation_create.dart' as _i8w5m1f8;
import 'reservations/dtos/reservation_create.dart' as _iy7p1gx0;
import 'reservations/dtos/reservation_customer_match.dart' as _i8125fsw;
import 'reservations/dtos/reservation_error_code.dart' as _ik5ecx68;
import 'reservations/dtos/reservation_exception.dart' as _iog9n1vh;
import 'reservations/dtos/reservation_view.dart' as _ircxdpx7;
import 'reservations/reservation_phase.dart' as _ij54j0d7;
import 'reservations/reservation_status.dart' as _igxvw6d4;
import 'stats/dtos/platform_stats.dart' as _igzxiay6;
import 'stats/dtos/public_pack_usage.dart' as _icz9v6v9;
import 'tables/dtos/table_floor_status.dart' as _i64byz7d;
import 'tables/dtos/table_list_filter.dart' as _iuz62fg4;
import 'tables/dtos/venue_table_create.dart' as _iui9xd5q;
import 'tables/dtos/venue_table_error_code.dart' as _iqjhym86;
import 'tables/dtos/venue_table_exception.dart' as _iu19bhmp;
import 'tables/dtos/venue_table_update.dart' as _ie883ahu;
import 'tables/dtos/venue_table_view.dart' as _ifz0lfor;
export 'auth/dtos/account_error_code.dart';
export 'auth/dtos/account_exception.dart';
export 'auth/dtos/actor_type.dart';
export 'auth/dtos/auth_token_result.dart';
export 'auth/dtos/change_password_request.dart';
export 'auth/dtos/customer_session_view.dart';
export 'auth/dtos/email_login_request.dart';
export 'auth/dtos/email_register_create.dart';
export 'auth/dtos/employee_create.dart';
export 'auth/dtos/employee_page.dart';
export 'auth/dtos/employee_session_view.dart';
export 'auth/dtos/employee_update.dart';
export 'auth/dtos/employee_view.dart';
export 'auth/dtos/owner_session_view.dart';
export 'auth/dtos/password_reset_confirm.dart';
export 'auth/dtos/password_reset_request.dart';
export 'auth/dtos/password_reset_request_result.dart';
export 'auth/dtos/platform_person_page.dart';
export 'auth/dtos/platform_person_view.dart';
export 'auth/dtos/profile_update.dart';
export 'auth/dtos/super_admin_create.dart';
export 'auth/dtos/super_admin_page.dart';
export 'auth/dtos/super_admin_session_view.dart';
export 'auth/dtos/super_admin_update.dart';
export 'auth/dtos/super_admin_view.dart';
export 'auth/dtos/username_login_request.dart';
export 'buildings/dtos/admin_building_detail.dart';
export 'buildings/dtos/admin_building_page.dart';
export 'buildings/dtos/admin_building_view.dart';
export 'buildings/dtos/building_create.dart';
export 'buildings/dtos/building_error_code.dart';
export 'buildings/dtos/building_exception.dart';
export 'buildings/dtos/building_page.dart';
export 'buildings/dtos/building_update.dart';
export 'buildings/dtos/building_view.dart';
export 'buildings/dtos/country_building_stat.dart';
export 'buildings/dtos/strict_mode_step.dart';
export 'cash_register/cash_register_status.dart';
export 'cash_register/dtos/cash_register_error_code.dart';
export 'cash_register/dtos/cash_register_exception.dart';
export 'cash_register/dtos/cash_register_page.dart';
export 'cash_register/dtos/cash_register_session_view.dart';
export 'dashboard/dtos/dashboard_summary.dart';
export 'discovery/dtos/customer_article_preview.dart';
export 'discovery/dtos/customer_category_preview.dart';
export 'discovery/dtos/customer_menu.dart';
export 'discovery/dtos/customer_menu_section.dart';
export 'discovery/dtos/customer_seated_table.dart';
export 'discovery/dtos/customer_table_preview.dart';
export 'discovery/dtos/customer_venue_card.dart';
export 'discovery/dtos/customer_venue_detail.dart';
export 'discovery/dtos/customer_venue_page.dart';
export 'discovery/dtos/place_error_code.dart';
export 'discovery/dtos/place_exception.dart';
export 'discovery/dtos/place_hit.dart';
export 'employee_access/dtos/employee_access_create.dart';
export 'employee_access/dtos/employee_access_error_code.dart';
export 'employee_access/dtos/employee_access_exception.dart';
export 'employee_access/dtos/employee_access_page.dart';
export 'employee_access/dtos/employee_access_update.dart';
export 'employee_access/dtos/employee_access_view.dart';
export 'menu/dtos/article_composition_create.dart';
export 'menu/dtos/article_composition_error_code.dart';
export 'menu/dtos/article_composition_exception.dart';
export 'menu/dtos/article_composition_update.dart';
export 'menu/dtos/article_composition_view.dart';
export 'menu/dtos/ingredient_create.dart';
export 'menu/dtos/ingredient_error_code.dart';
export 'menu/dtos/ingredient_exception.dart';
export 'menu/dtos/ingredient_page.dart';
export 'menu/dtos/ingredient_restock.dart';
export 'menu/dtos/ingredient_view.dart';
export 'menu/dtos/menu_article_create.dart';
export 'menu/dtos/menu_article_error_code.dart';
export 'menu/dtos/menu_article_exception.dart';
export 'menu/dtos/menu_article_update.dart';
export 'menu/dtos/menu_article_view.dart';
export 'menu/dtos/menu_category_create.dart';
export 'menu/dtos/menu_category_error_code.dart';
export 'menu/dtos/menu_category_exception.dart';
export 'menu/dtos/menu_category_page.dart';
export 'menu/dtos/menu_category_update.dart';
export 'menu/dtos/menu_category_view.dart';
export 'menu/dtos/units_type.dart';
export 'notifications/dtos/app_notification_kind.dart';
export 'notifications/dtos/app_notification_page.dart';
export 'notifications/dtos/app_notification_view.dart';
export 'notifications/dtos/notification_error_code.dart';
export 'notifications/dtos/notification_exception.dart';
export 'orders/dtos/customer_order_append.dart';
export 'orders/dtos/customer_order_item.dart';
export 'orders/dtos/customer_order_line.dart';
export 'orders/dtos/customer_order_live.dart';
export 'orders/dtos/customer_order_page.dart';
export 'orders/dtos/customer_order_place.dart';
export 'orders/dtos/customer_order_summary.dart';
export 'orders/dtos/customer_order_view.dart';
export 'orders/dtos/order_actor_view.dart';
export 'orders/dtos/order_add_items.dart';
export 'orders/dtos/order_board_event.dart';
export 'orders/dtos/order_board_event_kind.dart';
export 'orders/dtos/order_cancellation_reason.dart';
export 'orders/dtos/order_create.dart';
export 'orders/dtos/order_error_code.dart';
export 'orders/dtos/order_exception.dart';
export 'orders/dtos/order_item_create_line.dart';
export 'orders/dtos/order_item_status.dart';
export 'orders/dtos/order_item_status_update.dart';
export 'orders/dtos/order_item_view.dart';
export 'orders/dtos/order_page.dart';
export 'orders/dtos/order_status.dart';
export 'orders/dtos/order_view.dart';
export 'packs/dtos/building_pack_assignment_view.dart';
export 'packs/dtos/building_pack_end_reason.dart';
export 'packs/dtos/building_pack_view.dart';
export 'packs/dtos/pack_billing_period.dart';
export 'packs/dtos/pack_capabilities.dart';
export 'packs/dtos/pack_create.dart';
export 'packs/dtos/pack_error_code.dart';
export 'packs/dtos/pack_exception.dart';
export 'packs/dtos/pack_feature.dart';
export 'packs/dtos/pack_page.dart';
export 'packs/dtos/pack_public_view.dart';
export 'packs/dtos/pack_update.dart';
export 'packs/dtos/pack_view.dart';
export 'reservations/dtos/customer_reservation_create.dart';
export 'reservations/dtos/reservation_create.dart';
export 'reservations/dtos/reservation_customer_match.dart';
export 'reservations/dtos/reservation_error_code.dart';
export 'reservations/dtos/reservation_exception.dart';
export 'reservations/dtos/reservation_view.dart';
export 'reservations/reservation_phase.dart';
export 'reservations/reservation_status.dart';
export 'stats/dtos/platform_stats.dart';
export 'stats/dtos/public_pack_usage.dart';
export 'tables/dtos/table_floor_status.dart';
export 'tables/dtos/table_list_filter.dart';
export 'tables/dtos/venue_table_create.dart';
export 'tables/dtos/venue_table_error_code.dart';
export 'tables/dtos/venue_table_exception.dart';
export 'tables/dtos/venue_table_update.dart';
export 'tables/dtos/venue_table_view.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ipvvun4w.AccountErrorCode>,
          _isc.getType<_ivr1zpxc.AccountException>,
          _isc.getType<_ik5d360v.ActorType>,
          _isc.getType<_ihcr17cc.AuthTokenResult>,
          _isc.getType<_iavw4tqb.ChangePasswordRequest>,
          _isc.getType<_ith71up9.CustomerSessionView>,
          _isc.getType<_ibcfczkm.EmailLoginRequest>,
          _isc.getType<_iokpa1pa.EmailRegisterCreate>,
          _isc.getType<_iubn3z7h.EmployeeCreate>,
          _isc.getType<_iish3ytj.EmployeePage>,
          _isc.getType<_i5opmp1h.EmployeeSessionView>,
          _isc.getType<_i08axu9z.EmployeeUpdate>,
          _isc.getType<_inacnd8t.EmployeeView>,
          _isc.getType<_isqlfqk2.OwnerSessionView>,
          _isc.getType<_i9u54egm.PasswordResetConfirm>,
          _isc.getType<_in4l34z2.PasswordResetRequest>,
          _isc.getType<_ixrmg4rs.PasswordResetRequestResult>,
          _isc.getType<_i299iuwl.PlatformPersonPage>,
          _isc.getType<_im0nv2xr.PlatformPersonView>,
          _isc.getType<_iul4y12k.ProfileUpdate>,
          _isc.getType<_ieisqlnm.SuperAdminCreate>,
          _isc.getType<_iwurmzek.SuperAdminPage>,
          _isc.getType<_i4itilxd.SuperAdminSessionView>,
          _isc.getType<_iccfx1hz.SuperAdminUpdate>,
          _isc.getType<_ima36n4q.SuperAdminView>,
          _isc.getType<_i4npd3dl.UsernameLoginRequest>,
          _isc.getType<_imz5zx1p.AdminBuildingDetail>,
          _isc.getType<_i2fmmvbz.AdminBuildingPage>,
          _isc.getType<_ig4j3dzf.AdminBuildingView>,
          _isc.getType<_i8mj84pm.BuildingCreate>,
          _isc.getType<_ip56joo9.BuildingErrorCode>,
          _isc.getType<_ihbyyehn.BuildingException>,
          _isc.getType<_istreh1i.BuildingPage>,
          _isc.getType<_irbupqdx.BuildingUpdate>,
          _isc.getType<_i9ph7g7s.BuildingView>,
          _isc.getType<_i92kzdia.CountryBuildingStat>,
          _isc.getType<_i70klpnb.StrictModeStep>,
          _isc.getType<_iaxenp5f.CashRegisterStatus>,
          _isc.getType<_i0y3mhs7.CashRegisterErrorCode>,
          _isc.getType<_is7gj7rh.CashRegisterException>,
          _isc.getType<_iyf5p5aa.CashRegisterPage>,
          _isc.getType<_iizck86t.CashRegisterSessionView>,
          _isc.getType<_ie6zmm67.DashboardSummary>,
          _isc.getType<_ipvj66ag.CustomerArticlePreview>,
          _isc.getType<_ia0qwq20.CustomerCategoryPreview>,
          _isc.getType<_i6g8xgrj.CustomerMenu>,
          _isc.getType<_i15x0mxo.CustomerMenuSection>,
          _isc.getType<_i6iqxieg.CustomerSeatedTable>,
          _isc.getType<_iga4xgem.CustomerTablePreview>,
          _isc.getType<_irx49b3p.CustomerVenueCard>,
          _isc.getType<_i7jvptbt.CustomerVenueDetail>,
          _isc.getType<_ifmn6pnl.CustomerVenuePage>,
          _isc.getType<_id14pl4h.PlaceErrorCode>,
          _isc.getType<_i3rwc79w.PlaceException>,
          _isc.getType<_irmybich.PlaceHit>,
          _isc.getType<_izbvctbv.EmployeeAccessCreate>,
          _isc.getType<_ixnbpcjj.EmployeeAccessErrorCode>,
          _isc.getType<_ilz0jt85.EmployeeAccessException>,
          _isc.getType<_ibeoku4h.EmployeeAccessPage>,
          _isc.getType<_ifygdwz2.EmployeeAccessUpdate>,
          _isc.getType<_i8t0l2jw.EmployeeAccessView>,
          _isc.getType<_i6nq3709.ArticleCompositionCreate>,
          _isc.getType<_ibkg9l4z.ArticleCompositionErrorCode>,
          _isc.getType<_if82n88l.ArticleCompositionException>,
          _isc.getType<_ixk584py.ArticleCompositionUpdate>,
          _isc.getType<_ibgf2aer.ArticleCompositionView>,
          _isc.getType<_ii1yylu5.IngredientCreate>,
          _isc.getType<_i7okswdu.IngredientErrorCode>,
          _isc.getType<_i6yqbuhf.IngredientException>,
          _isc.getType<_ibw9d571.IngredientPage>,
          _isc.getType<_i1tfcnyz.IngredientRestock>,
          _isc.getType<_i8smn6k1.IngredientView>,
          _isc.getType<_ilqdzk9u.MenuArticleCreate>,
          _isc.getType<_i5kcaxik.MenuArticleErrorCode>,
          _isc.getType<_i2u77dvq.MenuArticleException>,
          _isc.getType<_i0z96yjp.MenuArticleUpdate>,
          _isc.getType<_in0m6e44.MenuArticleView>,
          _isc.getType<_i3y2wlpl.MenuCategoryCreate>,
          _isc.getType<_if8o71j1.MenuCategoryErrorCode>,
          _isc.getType<_idwl0wi8.MenuCategoryException>,
          _isc.getType<_imphhgkl.MenuCategoryPage>,
          _isc.getType<_iu0xgttg.MenuCategoryUpdate>,
          _isc.getType<_igs74mgr.MenuCategoryView>,
          _isc.getType<_ipcoxh71.UnitsType>,
          _isc.getType<_i9dekkgn.AppNotificationKind>,
          _isc.getType<_ija5hfle.AppNotificationPage>,
          _isc.getType<_i9qqazvn.AppNotificationView>,
          _isc.getType<_iyh8oqag.NotificationErrorCode>,
          _isc.getType<_ijg4tb97.NotificationException>,
          _isc.getType<_iq3ckjf2.CustomerOrderAppend>,
          _isc.getType<_i8sd1sxe.CustomerOrderItem>,
          _isc.getType<_ibdj4rsl.CustomerOrderLine>,
          _isc.getType<_icbofyty.CustomerOrderLive>,
          _isc.getType<_i19z85bh.CustomerOrderPage>,
          _isc.getType<_ilng8y1i.CustomerOrderPlace>,
          _isc.getType<_ipj20c5x.CustomerOrderSummary>,
          _isc.getType<_iw1gx7eb.CustomerOrderView>,
          _isc.getType<_ic5jn53k.OrderActorView>,
          _isc.getType<_iqdnv1pi.OrderAddItems>,
          _isc.getType<_i0e52r5d.OrderBoardEvent>,
          _isc.getType<_iavokc7u.OrderBoardEventKind>,
          _isc.getType<_iwctrinv.OrderCancellationReason>,
          _isc.getType<_iwmhqcsn.OrderCreate>,
          _isc.getType<_iepprhv5.OrderErrorCode>,
          _isc.getType<_iumotmt8.OrderException>,
          _isc.getType<_ihzk2s8h.OrderItemCreateLine>,
          _isc.getType<_ihsl512g.OrderItemStatus>,
          _isc.getType<_i8vmkag3.OrderItemStatusUpdate>,
          _isc.getType<_in19xqkp.OrderItemView>,
          _isc.getType<_iyracxy5.OrderPage>,
          _isc.getType<_iaqxrbm9.OrderStatus>,
          _isc.getType<_i5x25q0s.OrderView>,
          _isc.getType<_imgn43b3.BuildingPackAssignmentView>,
          _isc.getType<_i48cxm1k.BuildingPackEndReason>,
          _isc.getType<_inombaek.BuildingPackView>,
          _isc.getType<_ilfxay8b.PackBillingPeriod>,
          _isc.getType<_it41yevh.PackCapabilities>,
          _isc.getType<_i8zaxiah.PackCreate>,
          _isc.getType<_iop7u0ua.PackErrorCode>,
          _isc.getType<_i2wkabnn.PackException>,
          _isc.getType<_iujtn9zd.PackFeature>,
          _isc.getType<_i5b0y4d5.PackPage>,
          _isc.getType<_iprelrqf.PackPublicView>,
          _isc.getType<_icf9vjmf.PackUpdate>,
          _isc.getType<_ix8hsdo0.PackView>,
          _isc.getType<_i8w5m1f8.CustomerReservationCreate>,
          _isc.getType<_iy7p1gx0.ReservationCreate>,
          _isc.getType<_i8125fsw.ReservationCustomerMatch>,
          _isc.getType<_ik5ecx68.ReservationErrorCode>,
          _isc.getType<_iog9n1vh.ReservationException>,
          _isc.getType<_ircxdpx7.ReservationView>,
          _isc.getType<_ij54j0d7.ReservationPhase>,
          _isc.getType<_igxvw6d4.ReservationStatus>,
          _isc.getType<_igzxiay6.PlatformStats>,
          _isc.getType<_icz9v6v9.PublicPackUsage>,
          _isc.getType<_i64byz7d.TableFloorStatus>,
          _isc.getType<_iuz62fg4.TableListFilter>,
          _isc.getType<_iui9xd5q.VenueTableCreate>,
          _isc.getType<_iqjhym86.VenueTableErrorCode>,
          _isc.getType<_iu19bhmp.VenueTableException>,
          _isc.getType<_ie883ahu.VenueTableUpdate>,
          _isc.getType<_ifz0lfor.VenueTableView>,
          _isc.getType<_ipvvun4w.AccountErrorCode?>,
          _isc.getType<_ivr1zpxc.AccountException?>,
          _isc.getType<_ik5d360v.ActorType?>,
          _isc.getType<_ihcr17cc.AuthTokenResult?>,
          _isc.getType<_iavw4tqb.ChangePasswordRequest?>,
          _isc.getType<_ith71up9.CustomerSessionView?>,
          _isc.getType<_ibcfczkm.EmailLoginRequest?>,
          _isc.getType<_iokpa1pa.EmailRegisterCreate?>,
          _isc.getType<_iubn3z7h.EmployeeCreate?>,
          _isc.getType<_iish3ytj.EmployeePage?>,
          _isc.getType<_i5opmp1h.EmployeeSessionView?>,
          _isc.getType<_i08axu9z.EmployeeUpdate?>,
          _isc.getType<_inacnd8t.EmployeeView?>,
          _isc.getType<_isqlfqk2.OwnerSessionView?>,
          _isc.getType<_i9u54egm.PasswordResetConfirm?>,
          _isc.getType<_in4l34z2.PasswordResetRequest?>,
          _isc.getType<_ixrmg4rs.PasswordResetRequestResult?>,
          _isc.getType<_i299iuwl.PlatformPersonPage?>,
          _isc.getType<_im0nv2xr.PlatformPersonView?>,
          _isc.getType<_iul4y12k.ProfileUpdate?>,
          _isc.getType<_ieisqlnm.SuperAdminCreate?>,
          _isc.getType<_iwurmzek.SuperAdminPage?>,
          _isc.getType<_i4itilxd.SuperAdminSessionView?>,
          _isc.getType<_iccfx1hz.SuperAdminUpdate?>,
          _isc.getType<_ima36n4q.SuperAdminView?>,
          _isc.getType<_i4npd3dl.UsernameLoginRequest?>,
          _isc.getType<_imz5zx1p.AdminBuildingDetail?>,
          _isc.getType<_i2fmmvbz.AdminBuildingPage?>,
          _isc.getType<_ig4j3dzf.AdminBuildingView?>,
          _isc.getType<_i8mj84pm.BuildingCreate?>,
          _isc.getType<_ip56joo9.BuildingErrorCode?>,
          _isc.getType<_ihbyyehn.BuildingException?>,
          _isc.getType<_istreh1i.BuildingPage?>,
          _isc.getType<_irbupqdx.BuildingUpdate?>,
          _isc.getType<_i9ph7g7s.BuildingView?>,
          _isc.getType<_i92kzdia.CountryBuildingStat?>,
          _isc.getType<_i70klpnb.StrictModeStep?>,
          _isc.getType<_iaxenp5f.CashRegisterStatus?>,
          _isc.getType<_i0y3mhs7.CashRegisterErrorCode?>,
          _isc.getType<_is7gj7rh.CashRegisterException?>,
          _isc.getType<_iyf5p5aa.CashRegisterPage?>,
          _isc.getType<_iizck86t.CashRegisterSessionView?>,
          _isc.getType<_ie6zmm67.DashboardSummary?>,
          _isc.getType<_ipvj66ag.CustomerArticlePreview?>,
          _isc.getType<_ia0qwq20.CustomerCategoryPreview?>,
          _isc.getType<_i6g8xgrj.CustomerMenu?>,
          _isc.getType<_i15x0mxo.CustomerMenuSection?>,
          _isc.getType<_i6iqxieg.CustomerSeatedTable?>,
          _isc.getType<_iga4xgem.CustomerTablePreview?>,
          _isc.getType<_irx49b3p.CustomerVenueCard?>,
          _isc.getType<_i7jvptbt.CustomerVenueDetail?>,
          _isc.getType<_ifmn6pnl.CustomerVenuePage?>,
          _isc.getType<_id14pl4h.PlaceErrorCode?>,
          _isc.getType<_i3rwc79w.PlaceException?>,
          _isc.getType<_irmybich.PlaceHit?>,
          _isc.getType<_izbvctbv.EmployeeAccessCreate?>,
          _isc.getType<_ixnbpcjj.EmployeeAccessErrorCode?>,
          _isc.getType<_ilz0jt85.EmployeeAccessException?>,
          _isc.getType<_ibeoku4h.EmployeeAccessPage?>,
          _isc.getType<_ifygdwz2.EmployeeAccessUpdate?>,
          _isc.getType<_i8t0l2jw.EmployeeAccessView?>,
          _isc.getType<_i6nq3709.ArticleCompositionCreate?>,
          _isc.getType<_ibkg9l4z.ArticleCompositionErrorCode?>,
          _isc.getType<_if82n88l.ArticleCompositionException?>,
          _isc.getType<_ixk584py.ArticleCompositionUpdate?>,
          _isc.getType<_ibgf2aer.ArticleCompositionView?>,
          _isc.getType<_ii1yylu5.IngredientCreate?>,
          _isc.getType<_i7okswdu.IngredientErrorCode?>,
          _isc.getType<_i6yqbuhf.IngredientException?>,
          _isc.getType<_ibw9d571.IngredientPage?>,
          _isc.getType<_i1tfcnyz.IngredientRestock?>,
          _isc.getType<_i8smn6k1.IngredientView?>,
          _isc.getType<_ilqdzk9u.MenuArticleCreate?>,
          _isc.getType<_i5kcaxik.MenuArticleErrorCode?>,
          _isc.getType<_i2u77dvq.MenuArticleException?>,
          _isc.getType<_i0z96yjp.MenuArticleUpdate?>,
          _isc.getType<_in0m6e44.MenuArticleView?>,
          _isc.getType<_i3y2wlpl.MenuCategoryCreate?>,
          _isc.getType<_if8o71j1.MenuCategoryErrorCode?>,
          _isc.getType<_idwl0wi8.MenuCategoryException?>,
          _isc.getType<_imphhgkl.MenuCategoryPage?>,
          _isc.getType<_iu0xgttg.MenuCategoryUpdate?>,
          _isc.getType<_igs74mgr.MenuCategoryView?>,
          _isc.getType<_ipcoxh71.UnitsType?>,
          _isc.getType<_i9dekkgn.AppNotificationKind?>,
          _isc.getType<_ija5hfle.AppNotificationPage?>,
          _isc.getType<_i9qqazvn.AppNotificationView?>,
          _isc.getType<_iyh8oqag.NotificationErrorCode?>,
          _isc.getType<_ijg4tb97.NotificationException?>,
          _isc.getType<_iq3ckjf2.CustomerOrderAppend?>,
          _isc.getType<_i8sd1sxe.CustomerOrderItem?>,
          _isc.getType<_ibdj4rsl.CustomerOrderLine?>,
          _isc.getType<_icbofyty.CustomerOrderLive?>,
          _isc.getType<_i19z85bh.CustomerOrderPage?>,
          _isc.getType<_ilng8y1i.CustomerOrderPlace?>,
          _isc.getType<_ipj20c5x.CustomerOrderSummary?>,
          _isc.getType<_iw1gx7eb.CustomerOrderView?>,
          _isc.getType<_ic5jn53k.OrderActorView?>,
          _isc.getType<_iqdnv1pi.OrderAddItems?>,
          _isc.getType<_i0e52r5d.OrderBoardEvent?>,
          _isc.getType<_iavokc7u.OrderBoardEventKind?>,
          _isc.getType<_iwctrinv.OrderCancellationReason?>,
          _isc.getType<_iwmhqcsn.OrderCreate?>,
          _isc.getType<_iepprhv5.OrderErrorCode?>,
          _isc.getType<_iumotmt8.OrderException?>,
          _isc.getType<_ihzk2s8h.OrderItemCreateLine?>,
          _isc.getType<_ihsl512g.OrderItemStatus?>,
          _isc.getType<_i8vmkag3.OrderItemStatusUpdate?>,
          _isc.getType<_in19xqkp.OrderItemView?>,
          _isc.getType<_iyracxy5.OrderPage?>,
          _isc.getType<_iaqxrbm9.OrderStatus?>,
          _isc.getType<_i5x25q0s.OrderView?>,
          _isc.getType<_imgn43b3.BuildingPackAssignmentView?>,
          _isc.getType<_i48cxm1k.BuildingPackEndReason?>,
          _isc.getType<_inombaek.BuildingPackView?>,
          _isc.getType<_ilfxay8b.PackBillingPeriod?>,
          _isc.getType<_it41yevh.PackCapabilities?>,
          _isc.getType<_i8zaxiah.PackCreate?>,
          _isc.getType<_iop7u0ua.PackErrorCode?>,
          _isc.getType<_i2wkabnn.PackException?>,
          _isc.getType<_iujtn9zd.PackFeature?>,
          _isc.getType<_i5b0y4d5.PackPage?>,
          _isc.getType<_iprelrqf.PackPublicView?>,
          _isc.getType<_icf9vjmf.PackUpdate?>,
          _isc.getType<_ix8hsdo0.PackView?>,
          _isc.getType<_i8w5m1f8.CustomerReservationCreate?>,
          _isc.getType<_iy7p1gx0.ReservationCreate?>,
          _isc.getType<_i8125fsw.ReservationCustomerMatch?>,
          _isc.getType<_ik5ecx68.ReservationErrorCode?>,
          _isc.getType<_iog9n1vh.ReservationException?>,
          _isc.getType<_ircxdpx7.ReservationView?>,
          _isc.getType<_ij54j0d7.ReservationPhase?>,
          _isc.getType<_igxvw6d4.ReservationStatus?>,
          _isc.getType<_igzxiay6.PlatformStats?>,
          _isc.getType<_icz9v6v9.PublicPackUsage?>,
          _isc.getType<_i64byz7d.TableFloorStatus?>,
          _isc.getType<_iuz62fg4.TableListFilter?>,
          _isc.getType<_iui9xd5q.VenueTableCreate?>,
          _isc.getType<_iqjhym86.VenueTableErrorCode?>,
          _isc.getType<_iu19bhmp.VenueTableException?>,
          _isc.getType<_ie883ahu.VenueTableUpdate?>,
          _isc.getType<_ifz0lfor.VenueTableView?>,
          _isc.getType<List<_inacnd8t.EmployeeView>>,
          _isc.getType<List<_im0nv2xr.PlatformPersonView>>,
          _isc.getType<List<_ima36n4q.SuperAdminView>>,
          _isc.getType<List<_imgn43b3.BuildingPackAssignmentView>>,
          _isc.getType<List<_ig4j3dzf.AdminBuildingView>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_i70klpnb.StrictModeStep>>,
          _isc.getType<List<_i9ph7g7s.BuildingView>>,
          _isc.getType<List<_isc.UuidValue>>,
          _isc.getType<List<_iizck86t.CashRegisterSessionView>>,
          _isc.getType<List<_i15x0mxo.CustomerMenuSection>>,
          _isc.getType<List<_ia0qwq20.CustomerCategoryPreview>>,
          _isc.getType<List<_ipvj66ag.CustomerArticlePreview>>,
          _isc.getType<List<_iga4xgem.CustomerTablePreview>>,
          _isc.getType<List<_irx49b3p.CustomerVenueCard>>,
          _isc.getType<List<_i8t0l2jw.EmployeeAccessView>>,
          _isc.getType<List<_i8smn6k1.IngredientView>>,
          _isc.getType<List<_igs74mgr.MenuCategoryView>>,
          _isc.getType<List<_i9qqazvn.AppNotificationView>>,
          _isc.getType<List<_i8sd1sxe.CustomerOrderItem>>,
          _isc.getType<List<_ipj20c5x.CustomerOrderSummary>>,
          _isc.getType<List<_ibdj4rsl.CustomerOrderLine>>,
          _isc.getType<List<_ihzk2s8h.OrderItemCreateLine>>,
          _isc.getType<List<_i5x25q0s.OrderView>>,
          _isc.getType<List<_in19xqkp.OrderItemView>>,
          _isc.getType<List<_ix8hsdo0.PackView>>,
          _isc.getType<List<int>>,
          _isc.getType<List<_icz9v6v9.PublicPackUsage>>,
          _isc.getType<List<_iebf7xye.CountryBuildingStat>>,
          _isc.getType<List<_ijgfn5qw.PlaceHit>>,
          _isc.getType<List<_ier7rmyd.ArticleCompositionView>>,
          _isc.getType<List<_i8rrzffs.MenuArticleView>>,
          _isc.getType<List<_ir1kads3.PackPublicView>>,
          _isc.getType<List<_ixub33vy.ReservationView>>,
          _isc.getType<List<_isc.UuidValue>>,
          _isc.getType<List<_io69v53p.ReservationCustomerMatch>>,
          _isc.getType<List<_ihz72ioq.VenueTableView>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AccountErrorCode',
          'AccountException',
          'ActorType',
          'AuthTokenResult',
          'ChangePasswordRequest',
          'CustomerSessionView',
          'EmailLoginRequest',
          'EmailRegisterCreate',
          'EmployeeCreate',
          'EmployeePage',
          'EmployeeSessionView',
          'EmployeeUpdate',
          'EmployeeView',
          'OwnerSessionView',
          'PasswordResetConfirm',
          'PasswordResetRequest',
          'PasswordResetRequestResult',
          'PlatformPersonPage',
          'PlatformPersonView',
          'ProfileUpdate',
          'SuperAdminCreate',
          'SuperAdminPage',
          'SuperAdminSessionView',
          'SuperAdminUpdate',
          'SuperAdminView',
          'UsernameLoginRequest',
          'AdminBuildingDetail',
          'AdminBuildingPage',
          'AdminBuildingView',
          'BuildingCreate',
          'BuildingErrorCode',
          'BuildingException',
          'BuildingPage',
          'BuildingUpdate',
          'BuildingView',
          'CountryBuildingStat',
          'StrictModeStep',
          'CashRegisterStatus',
          'CashRegisterErrorCode',
          'CashRegisterException',
          'CashRegisterPage',
          'CashRegisterSessionView',
          'DashboardSummary',
          'CustomerArticlePreview',
          'CustomerCategoryPreview',
          'CustomerMenu',
          'CustomerMenuSection',
          'CustomerSeatedTable',
          'CustomerTablePreview',
          'CustomerVenueCard',
          'CustomerVenueDetail',
          'CustomerVenuePage',
          'PlaceErrorCode',
          'PlaceException',
          'PlaceHit',
          'EmployeeAccessCreate',
          'EmployeeAccessErrorCode',
          'EmployeeAccessException',
          'EmployeeAccessPage',
          'EmployeeAccessUpdate',
          'EmployeeAccessView',
          'ArticleCompositionCreate',
          'ArticleCompositionErrorCode',
          'ArticleCompositionException',
          'ArticleCompositionUpdate',
          'ArticleCompositionView',
          'IngredientCreate',
          'IngredientErrorCode',
          'IngredientException',
          'IngredientPage',
          'IngredientRestock',
          'IngredientView',
          'MenuArticleCreate',
          'MenuArticleErrorCode',
          'MenuArticleException',
          'MenuArticleUpdate',
          'MenuArticleView',
          'MenuCategoryCreate',
          'MenuCategoryErrorCode',
          'MenuCategoryException',
          'MenuCategoryPage',
          'MenuCategoryUpdate',
          'MenuCategoryView',
          'UnitsType',
          'AppNotificationKind',
          'AppNotificationPage',
          'AppNotificationView',
          'NotificationErrorCode',
          'NotificationException',
          'CustomerOrderAppend',
          'CustomerOrderItem',
          'CustomerOrderLine',
          'CustomerOrderLive',
          'CustomerOrderPage',
          'CustomerOrderPlace',
          'CustomerOrderSummary',
          'CustomerOrderView',
          'OrderActorView',
          'OrderAddItems',
          'OrderBoardEvent',
          'OrderBoardEventKind',
          'OrderCancellationReason',
          'OrderCreate',
          'OrderErrorCode',
          'OrderException',
          'OrderItemCreateLine',
          'OrderItemStatus',
          'OrderItemStatusUpdate',
          'OrderItemView',
          'OrderPage',
          'OrderStatus',
          'OrderView',
          'BuildingPackAssignmentView',
          'BuildingPackEndReason',
          'BuildingPackView',
          'PackBillingPeriod',
          'PackCapabilities',
          'PackCreate',
          'PackErrorCode',
          'PackException',
          'PackFeature',
          'PackPage',
          'PackPublicView',
          'PackUpdate',
          'PackView',
          'CustomerReservationCreate',
          'ReservationCreate',
          'ReservationCustomerMatch',
          'ReservationErrorCode',
          'ReservationException',
          'ReservationView',
          'ReservationPhase',
          'ReservationStatus',
          'PlatformStats',
          'PublicPackUsage',
          'TableFloorStatus',
          'TableListFilter',
          'VenueTableCreate',
          'VenueTableErrorCode',
          'VenueTableException',
          'VenueTableUpdate',
          'VenueTableView',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ipvvun4w.AccountErrorCode) {
      return _ipvvun4w.AccountErrorCode.fromJson(data) as T;
    }
    if (t == _ivr1zpxc.AccountException) {
      return _ivr1zpxc.AccountException.fromJson(data) as T;
    }
    if (t == _ik5d360v.ActorType) {
      return _ik5d360v.ActorType.fromJson(data) as T;
    }
    if (t == _ihcr17cc.AuthTokenResult) {
      return _ihcr17cc.AuthTokenResult.fromJson(data) as T;
    }
    if (t == _iavw4tqb.ChangePasswordRequest) {
      return _iavw4tqb.ChangePasswordRequest.fromJson(data) as T;
    }
    if (t == _ith71up9.CustomerSessionView) {
      return _ith71up9.CustomerSessionView.fromJson(data) as T;
    }
    if (t == _ibcfczkm.EmailLoginRequest) {
      return _ibcfczkm.EmailLoginRequest.fromJson(data) as T;
    }
    if (t == _iokpa1pa.EmailRegisterCreate) {
      return _iokpa1pa.EmailRegisterCreate.fromJson(data) as T;
    }
    if (t == _iubn3z7h.EmployeeCreate) {
      return _iubn3z7h.EmployeeCreate.fromJson(data) as T;
    }
    if (t == _iish3ytj.EmployeePage) {
      return _iish3ytj.EmployeePage.fromJson(data) as T;
    }
    if (t == _i5opmp1h.EmployeeSessionView) {
      return _i5opmp1h.EmployeeSessionView.fromJson(data) as T;
    }
    if (t == _i08axu9z.EmployeeUpdate) {
      return _i08axu9z.EmployeeUpdate.fromJson(data) as T;
    }
    if (t == _inacnd8t.EmployeeView) {
      return _inacnd8t.EmployeeView.fromJson(data) as T;
    }
    if (t == _isqlfqk2.OwnerSessionView) {
      return _isqlfqk2.OwnerSessionView.fromJson(data) as T;
    }
    if (t == _i9u54egm.PasswordResetConfirm) {
      return _i9u54egm.PasswordResetConfirm.fromJson(data) as T;
    }
    if (t == _in4l34z2.PasswordResetRequest) {
      return _in4l34z2.PasswordResetRequest.fromJson(data) as T;
    }
    if (t == _ixrmg4rs.PasswordResetRequestResult) {
      return _ixrmg4rs.PasswordResetRequestResult.fromJson(data) as T;
    }
    if (t == _i299iuwl.PlatformPersonPage) {
      return _i299iuwl.PlatformPersonPage.fromJson(data) as T;
    }
    if (t == _im0nv2xr.PlatformPersonView) {
      return _im0nv2xr.PlatformPersonView.fromJson(data) as T;
    }
    if (t == _iul4y12k.ProfileUpdate) {
      return _iul4y12k.ProfileUpdate.fromJson(data) as T;
    }
    if (t == _ieisqlnm.SuperAdminCreate) {
      return _ieisqlnm.SuperAdminCreate.fromJson(data) as T;
    }
    if (t == _iwurmzek.SuperAdminPage) {
      return _iwurmzek.SuperAdminPage.fromJson(data) as T;
    }
    if (t == _i4itilxd.SuperAdminSessionView) {
      return _i4itilxd.SuperAdminSessionView.fromJson(data) as T;
    }
    if (t == _iccfx1hz.SuperAdminUpdate) {
      return _iccfx1hz.SuperAdminUpdate.fromJson(data) as T;
    }
    if (t == _ima36n4q.SuperAdminView) {
      return _ima36n4q.SuperAdminView.fromJson(data) as T;
    }
    if (t == _i4npd3dl.UsernameLoginRequest) {
      return _i4npd3dl.UsernameLoginRequest.fromJson(data) as T;
    }
    if (t == _imz5zx1p.AdminBuildingDetail) {
      return _imz5zx1p.AdminBuildingDetail.fromJson(data) as T;
    }
    if (t == _i2fmmvbz.AdminBuildingPage) {
      return _i2fmmvbz.AdminBuildingPage.fromJson(data) as T;
    }
    if (t == _ig4j3dzf.AdminBuildingView) {
      return _ig4j3dzf.AdminBuildingView.fromJson(data) as T;
    }
    if (t == _i8mj84pm.BuildingCreate) {
      return _i8mj84pm.BuildingCreate.fromJson(data) as T;
    }
    if (t == _ip56joo9.BuildingErrorCode) {
      return _ip56joo9.BuildingErrorCode.fromJson(data) as T;
    }
    if (t == _ihbyyehn.BuildingException) {
      return _ihbyyehn.BuildingException.fromJson(data) as T;
    }
    if (t == _istreh1i.BuildingPage) {
      return _istreh1i.BuildingPage.fromJson(data) as T;
    }
    if (t == _irbupqdx.BuildingUpdate) {
      return _irbupqdx.BuildingUpdate.fromJson(data) as T;
    }
    if (t == _i9ph7g7s.BuildingView) {
      return _i9ph7g7s.BuildingView.fromJson(data) as T;
    }
    if (t == _i92kzdia.CountryBuildingStat) {
      return _i92kzdia.CountryBuildingStat.fromJson(data) as T;
    }
    if (t == _i70klpnb.StrictModeStep) {
      return _i70klpnb.StrictModeStep.fromJson(data) as T;
    }
    if (t == _iaxenp5f.CashRegisterStatus) {
      return _iaxenp5f.CashRegisterStatus.fromJson(data) as T;
    }
    if (t == _i0y3mhs7.CashRegisterErrorCode) {
      return _i0y3mhs7.CashRegisterErrorCode.fromJson(data) as T;
    }
    if (t == _is7gj7rh.CashRegisterException) {
      return _is7gj7rh.CashRegisterException.fromJson(data) as T;
    }
    if (t == _iyf5p5aa.CashRegisterPage) {
      return _iyf5p5aa.CashRegisterPage.fromJson(data) as T;
    }
    if (t == _iizck86t.CashRegisterSessionView) {
      return _iizck86t.CashRegisterSessionView.fromJson(data) as T;
    }
    if (t == _ie6zmm67.DashboardSummary) {
      return _ie6zmm67.DashboardSummary.fromJson(data) as T;
    }
    if (t == _ipvj66ag.CustomerArticlePreview) {
      return _ipvj66ag.CustomerArticlePreview.fromJson(data) as T;
    }
    if (t == _ia0qwq20.CustomerCategoryPreview) {
      return _ia0qwq20.CustomerCategoryPreview.fromJson(data) as T;
    }
    if (t == _i6g8xgrj.CustomerMenu) {
      return _i6g8xgrj.CustomerMenu.fromJson(data) as T;
    }
    if (t == _i15x0mxo.CustomerMenuSection) {
      return _i15x0mxo.CustomerMenuSection.fromJson(data) as T;
    }
    if (t == _i6iqxieg.CustomerSeatedTable) {
      return _i6iqxieg.CustomerSeatedTable.fromJson(data) as T;
    }
    if (t == _iga4xgem.CustomerTablePreview) {
      return _iga4xgem.CustomerTablePreview.fromJson(data) as T;
    }
    if (t == _irx49b3p.CustomerVenueCard) {
      return _irx49b3p.CustomerVenueCard.fromJson(data) as T;
    }
    if (t == _i7jvptbt.CustomerVenueDetail) {
      return _i7jvptbt.CustomerVenueDetail.fromJson(data) as T;
    }
    if (t == _ifmn6pnl.CustomerVenuePage) {
      return _ifmn6pnl.CustomerVenuePage.fromJson(data) as T;
    }
    if (t == _id14pl4h.PlaceErrorCode) {
      return _id14pl4h.PlaceErrorCode.fromJson(data) as T;
    }
    if (t == _i3rwc79w.PlaceException) {
      return _i3rwc79w.PlaceException.fromJson(data) as T;
    }
    if (t == _irmybich.PlaceHit) {
      return _irmybich.PlaceHit.fromJson(data) as T;
    }
    if (t == _izbvctbv.EmployeeAccessCreate) {
      return _izbvctbv.EmployeeAccessCreate.fromJson(data) as T;
    }
    if (t == _ixnbpcjj.EmployeeAccessErrorCode) {
      return _ixnbpcjj.EmployeeAccessErrorCode.fromJson(data) as T;
    }
    if (t == _ilz0jt85.EmployeeAccessException) {
      return _ilz0jt85.EmployeeAccessException.fromJson(data) as T;
    }
    if (t == _ibeoku4h.EmployeeAccessPage) {
      return _ibeoku4h.EmployeeAccessPage.fromJson(data) as T;
    }
    if (t == _ifygdwz2.EmployeeAccessUpdate) {
      return _ifygdwz2.EmployeeAccessUpdate.fromJson(data) as T;
    }
    if (t == _i8t0l2jw.EmployeeAccessView) {
      return _i8t0l2jw.EmployeeAccessView.fromJson(data) as T;
    }
    if (t == _i6nq3709.ArticleCompositionCreate) {
      return _i6nq3709.ArticleCompositionCreate.fromJson(data) as T;
    }
    if (t == _ibkg9l4z.ArticleCompositionErrorCode) {
      return _ibkg9l4z.ArticleCompositionErrorCode.fromJson(data) as T;
    }
    if (t == _if82n88l.ArticleCompositionException) {
      return _if82n88l.ArticleCompositionException.fromJson(data) as T;
    }
    if (t == _ixk584py.ArticleCompositionUpdate) {
      return _ixk584py.ArticleCompositionUpdate.fromJson(data) as T;
    }
    if (t == _ibgf2aer.ArticleCompositionView) {
      return _ibgf2aer.ArticleCompositionView.fromJson(data) as T;
    }
    if (t == _ii1yylu5.IngredientCreate) {
      return _ii1yylu5.IngredientCreate.fromJson(data) as T;
    }
    if (t == _i7okswdu.IngredientErrorCode) {
      return _i7okswdu.IngredientErrorCode.fromJson(data) as T;
    }
    if (t == _i6yqbuhf.IngredientException) {
      return _i6yqbuhf.IngredientException.fromJson(data) as T;
    }
    if (t == _ibw9d571.IngredientPage) {
      return _ibw9d571.IngredientPage.fromJson(data) as T;
    }
    if (t == _i1tfcnyz.IngredientRestock) {
      return _i1tfcnyz.IngredientRestock.fromJson(data) as T;
    }
    if (t == _i8smn6k1.IngredientView) {
      return _i8smn6k1.IngredientView.fromJson(data) as T;
    }
    if (t == _ilqdzk9u.MenuArticleCreate) {
      return _ilqdzk9u.MenuArticleCreate.fromJson(data) as T;
    }
    if (t == _i5kcaxik.MenuArticleErrorCode) {
      return _i5kcaxik.MenuArticleErrorCode.fromJson(data) as T;
    }
    if (t == _i2u77dvq.MenuArticleException) {
      return _i2u77dvq.MenuArticleException.fromJson(data) as T;
    }
    if (t == _i0z96yjp.MenuArticleUpdate) {
      return _i0z96yjp.MenuArticleUpdate.fromJson(data) as T;
    }
    if (t == _in0m6e44.MenuArticleView) {
      return _in0m6e44.MenuArticleView.fromJson(data) as T;
    }
    if (t == _i3y2wlpl.MenuCategoryCreate) {
      return _i3y2wlpl.MenuCategoryCreate.fromJson(data) as T;
    }
    if (t == _if8o71j1.MenuCategoryErrorCode) {
      return _if8o71j1.MenuCategoryErrorCode.fromJson(data) as T;
    }
    if (t == _idwl0wi8.MenuCategoryException) {
      return _idwl0wi8.MenuCategoryException.fromJson(data) as T;
    }
    if (t == _imphhgkl.MenuCategoryPage) {
      return _imphhgkl.MenuCategoryPage.fromJson(data) as T;
    }
    if (t == _iu0xgttg.MenuCategoryUpdate) {
      return _iu0xgttg.MenuCategoryUpdate.fromJson(data) as T;
    }
    if (t == _igs74mgr.MenuCategoryView) {
      return _igs74mgr.MenuCategoryView.fromJson(data) as T;
    }
    if (t == _ipcoxh71.UnitsType) {
      return _ipcoxh71.UnitsType.fromJson(data) as T;
    }
    if (t == _i9dekkgn.AppNotificationKind) {
      return _i9dekkgn.AppNotificationKind.fromJson(data) as T;
    }
    if (t == _ija5hfle.AppNotificationPage) {
      return _ija5hfle.AppNotificationPage.fromJson(data) as T;
    }
    if (t == _i9qqazvn.AppNotificationView) {
      return _i9qqazvn.AppNotificationView.fromJson(data) as T;
    }
    if (t == _iyh8oqag.NotificationErrorCode) {
      return _iyh8oqag.NotificationErrorCode.fromJson(data) as T;
    }
    if (t == _ijg4tb97.NotificationException) {
      return _ijg4tb97.NotificationException.fromJson(data) as T;
    }
    if (t == _iq3ckjf2.CustomerOrderAppend) {
      return _iq3ckjf2.CustomerOrderAppend.fromJson(data) as T;
    }
    if (t == _i8sd1sxe.CustomerOrderItem) {
      return _i8sd1sxe.CustomerOrderItem.fromJson(data) as T;
    }
    if (t == _ibdj4rsl.CustomerOrderLine) {
      return _ibdj4rsl.CustomerOrderLine.fromJson(data) as T;
    }
    if (t == _icbofyty.CustomerOrderLive) {
      return _icbofyty.CustomerOrderLive.fromJson(data) as T;
    }
    if (t == _i19z85bh.CustomerOrderPage) {
      return _i19z85bh.CustomerOrderPage.fromJson(data) as T;
    }
    if (t == _ilng8y1i.CustomerOrderPlace) {
      return _ilng8y1i.CustomerOrderPlace.fromJson(data) as T;
    }
    if (t == _ipj20c5x.CustomerOrderSummary) {
      return _ipj20c5x.CustomerOrderSummary.fromJson(data) as T;
    }
    if (t == _iw1gx7eb.CustomerOrderView) {
      return _iw1gx7eb.CustomerOrderView.fromJson(data) as T;
    }
    if (t == _ic5jn53k.OrderActorView) {
      return _ic5jn53k.OrderActorView.fromJson(data) as T;
    }
    if (t == _iqdnv1pi.OrderAddItems) {
      return _iqdnv1pi.OrderAddItems.fromJson(data) as T;
    }
    if (t == _i0e52r5d.OrderBoardEvent) {
      return _i0e52r5d.OrderBoardEvent.fromJson(data) as T;
    }
    if (t == _iavokc7u.OrderBoardEventKind) {
      return _iavokc7u.OrderBoardEventKind.fromJson(data) as T;
    }
    if (t == _iwctrinv.OrderCancellationReason) {
      return _iwctrinv.OrderCancellationReason.fromJson(data) as T;
    }
    if (t == _iwmhqcsn.OrderCreate) {
      return _iwmhqcsn.OrderCreate.fromJson(data) as T;
    }
    if (t == _iepprhv5.OrderErrorCode) {
      return _iepprhv5.OrderErrorCode.fromJson(data) as T;
    }
    if (t == _iumotmt8.OrderException) {
      return _iumotmt8.OrderException.fromJson(data) as T;
    }
    if (t == _ihzk2s8h.OrderItemCreateLine) {
      return _ihzk2s8h.OrderItemCreateLine.fromJson(data) as T;
    }
    if (t == _ihsl512g.OrderItemStatus) {
      return _ihsl512g.OrderItemStatus.fromJson(data) as T;
    }
    if (t == _i8vmkag3.OrderItemStatusUpdate) {
      return _i8vmkag3.OrderItemStatusUpdate.fromJson(data) as T;
    }
    if (t == _in19xqkp.OrderItemView) {
      return _in19xqkp.OrderItemView.fromJson(data) as T;
    }
    if (t == _iyracxy5.OrderPage) {
      return _iyracxy5.OrderPage.fromJson(data) as T;
    }
    if (t == _iaqxrbm9.OrderStatus) {
      return _iaqxrbm9.OrderStatus.fromJson(data) as T;
    }
    if (t == _i5x25q0s.OrderView) {
      return _i5x25q0s.OrderView.fromJson(data) as T;
    }
    if (t == _imgn43b3.BuildingPackAssignmentView) {
      return _imgn43b3.BuildingPackAssignmentView.fromJson(data) as T;
    }
    if (t == _i48cxm1k.BuildingPackEndReason) {
      return _i48cxm1k.BuildingPackEndReason.fromJson(data) as T;
    }
    if (t == _inombaek.BuildingPackView) {
      return _inombaek.BuildingPackView.fromJson(data) as T;
    }
    if (t == _ilfxay8b.PackBillingPeriod) {
      return _ilfxay8b.PackBillingPeriod.fromJson(data) as T;
    }
    if (t == _it41yevh.PackCapabilities) {
      return _it41yevh.PackCapabilities.fromJson(data) as T;
    }
    if (t == _i8zaxiah.PackCreate) {
      return _i8zaxiah.PackCreate.fromJson(data) as T;
    }
    if (t == _iop7u0ua.PackErrorCode) {
      return _iop7u0ua.PackErrorCode.fromJson(data) as T;
    }
    if (t == _i2wkabnn.PackException) {
      return _i2wkabnn.PackException.fromJson(data) as T;
    }
    if (t == _iujtn9zd.PackFeature) {
      return _iujtn9zd.PackFeature.fromJson(data) as T;
    }
    if (t == _i5b0y4d5.PackPage) {
      return _i5b0y4d5.PackPage.fromJson(data) as T;
    }
    if (t == _iprelrqf.PackPublicView) {
      return _iprelrqf.PackPublicView.fromJson(data) as T;
    }
    if (t == _icf9vjmf.PackUpdate) {
      return _icf9vjmf.PackUpdate.fromJson(data) as T;
    }
    if (t == _ix8hsdo0.PackView) {
      return _ix8hsdo0.PackView.fromJson(data) as T;
    }
    if (t == _i8w5m1f8.CustomerReservationCreate) {
      return _i8w5m1f8.CustomerReservationCreate.fromJson(data) as T;
    }
    if (t == _iy7p1gx0.ReservationCreate) {
      return _iy7p1gx0.ReservationCreate.fromJson(data) as T;
    }
    if (t == _i8125fsw.ReservationCustomerMatch) {
      return _i8125fsw.ReservationCustomerMatch.fromJson(data) as T;
    }
    if (t == _ik5ecx68.ReservationErrorCode) {
      return _ik5ecx68.ReservationErrorCode.fromJson(data) as T;
    }
    if (t == _iog9n1vh.ReservationException) {
      return _iog9n1vh.ReservationException.fromJson(data) as T;
    }
    if (t == _ircxdpx7.ReservationView) {
      return _ircxdpx7.ReservationView.fromJson(data) as T;
    }
    if (t == _ij54j0d7.ReservationPhase) {
      return _ij54j0d7.ReservationPhase.fromJson(data) as T;
    }
    if (t == _igxvw6d4.ReservationStatus) {
      return _igxvw6d4.ReservationStatus.fromJson(data) as T;
    }
    if (t == _igzxiay6.PlatformStats) {
      return _igzxiay6.PlatformStats.fromJson(data) as T;
    }
    if (t == _icz9v6v9.PublicPackUsage) {
      return _icz9v6v9.PublicPackUsage.fromJson(data) as T;
    }
    if (t == _i64byz7d.TableFloorStatus) {
      return _i64byz7d.TableFloorStatus.fromJson(data) as T;
    }
    if (t == _iuz62fg4.TableListFilter) {
      return _iuz62fg4.TableListFilter.fromJson(data) as T;
    }
    if (t == _iui9xd5q.VenueTableCreate) {
      return _iui9xd5q.VenueTableCreate.fromJson(data) as T;
    }
    if (t == _iqjhym86.VenueTableErrorCode) {
      return _iqjhym86.VenueTableErrorCode.fromJson(data) as T;
    }
    if (t == _iu19bhmp.VenueTableException) {
      return _iu19bhmp.VenueTableException.fromJson(data) as T;
    }
    if (t == _ie883ahu.VenueTableUpdate) {
      return _ie883ahu.VenueTableUpdate.fromJson(data) as T;
    }
    if (t == _ifz0lfor.VenueTableView) {
      return _ifz0lfor.VenueTableView.fromJson(data) as T;
    }
    if (t == _isc.getType<_ipvvun4w.AccountErrorCode?>()) {
      return (data != null ? _ipvvun4w.AccountErrorCode.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivr1zpxc.AccountException?>()) {
      return (data != null ? _ivr1zpxc.AccountException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ik5d360v.ActorType?>()) {
      return (data != null ? _ik5d360v.ActorType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihcr17cc.AuthTokenResult?>()) {
      return (data != null ? _ihcr17cc.AuthTokenResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iavw4tqb.ChangePasswordRequest?>()) {
      return (data != null
              ? _iavw4tqb.ChangePasswordRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ith71up9.CustomerSessionView?>()) {
      return (data != null
              ? _ith71up9.CustomerSessionView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ibcfczkm.EmailLoginRequest?>()) {
      return (data != null ? _ibcfczkm.EmailLoginRequest.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iokpa1pa.EmailRegisterCreate?>()) {
      return (data != null
              ? _iokpa1pa.EmailRegisterCreate.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iubn3z7h.EmployeeCreate?>()) {
      return (data != null ? _iubn3z7h.EmployeeCreate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iish3ytj.EmployeePage?>()) {
      return (data != null ? _iish3ytj.EmployeePage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5opmp1h.EmployeeSessionView?>()) {
      return (data != null
              ? _i5opmp1h.EmployeeSessionView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i08axu9z.EmployeeUpdate?>()) {
      return (data != null ? _i08axu9z.EmployeeUpdate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_inacnd8t.EmployeeView?>()) {
      return (data != null ? _inacnd8t.EmployeeView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_isqlfqk2.OwnerSessionView?>()) {
      return (data != null ? _isqlfqk2.OwnerSessionView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i9u54egm.PasswordResetConfirm?>()) {
      return (data != null
              ? _i9u54egm.PasswordResetConfirm.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_in4l34z2.PasswordResetRequest?>()) {
      return (data != null
              ? _in4l34z2.PasswordResetRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ixrmg4rs.PasswordResetRequestResult?>()) {
      return (data != null
              ? _ixrmg4rs.PasswordResetRequestResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i299iuwl.PlatformPersonPage?>()) {
      return (data != null ? _i299iuwl.PlatformPersonPage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_im0nv2xr.PlatformPersonView?>()) {
      return (data != null ? _im0nv2xr.PlatformPersonView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iul4y12k.ProfileUpdate?>()) {
      return (data != null ? _iul4y12k.ProfileUpdate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ieisqlnm.SuperAdminCreate?>()) {
      return (data != null ? _ieisqlnm.SuperAdminCreate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwurmzek.SuperAdminPage?>()) {
      return (data != null ? _iwurmzek.SuperAdminPage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4itilxd.SuperAdminSessionView?>()) {
      return (data != null
              ? _i4itilxd.SuperAdminSessionView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iccfx1hz.SuperAdminUpdate?>()) {
      return (data != null ? _iccfx1hz.SuperAdminUpdate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ima36n4q.SuperAdminView?>()) {
      return (data != null ? _ima36n4q.SuperAdminView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4npd3dl.UsernameLoginRequest?>()) {
      return (data != null
              ? _i4npd3dl.UsernameLoginRequest.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_imz5zx1p.AdminBuildingDetail?>()) {
      return (data != null
              ? _imz5zx1p.AdminBuildingDetail.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i2fmmvbz.AdminBuildingPage?>()) {
      return (data != null ? _i2fmmvbz.AdminBuildingPage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ig4j3dzf.AdminBuildingView?>()) {
      return (data != null ? _ig4j3dzf.AdminBuildingView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8mj84pm.BuildingCreate?>()) {
      return (data != null ? _i8mj84pm.BuildingCreate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ip56joo9.BuildingErrorCode?>()) {
      return (data != null ? _ip56joo9.BuildingErrorCode.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihbyyehn.BuildingException?>()) {
      return (data != null ? _ihbyyehn.BuildingException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_istreh1i.BuildingPage?>()) {
      return (data != null ? _istreh1i.BuildingPage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irbupqdx.BuildingUpdate?>()) {
      return (data != null ? _irbupqdx.BuildingUpdate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i9ph7g7s.BuildingView?>()) {
      return (data != null ? _i9ph7g7s.BuildingView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i92kzdia.CountryBuildingStat?>()) {
      return (data != null
              ? _i92kzdia.CountryBuildingStat.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i70klpnb.StrictModeStep?>()) {
      return (data != null ? _i70klpnb.StrictModeStep.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iaxenp5f.CashRegisterStatus?>()) {
      return (data != null ? _iaxenp5f.CashRegisterStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0y3mhs7.CashRegisterErrorCode?>()) {
      return (data != null
              ? _i0y3mhs7.CashRegisterErrorCode.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_is7gj7rh.CashRegisterException?>()) {
      return (data != null
              ? _is7gj7rh.CashRegisterException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iyf5p5aa.CashRegisterPage?>()) {
      return (data != null ? _iyf5p5aa.CashRegisterPage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iizck86t.CashRegisterSessionView?>()) {
      return (data != null
              ? _iizck86t.CashRegisterSessionView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ie6zmm67.DashboardSummary?>()) {
      return (data != null ? _ie6zmm67.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ipvj66ag.CustomerArticlePreview?>()) {
      return (data != null
              ? _ipvj66ag.CustomerArticlePreview.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ia0qwq20.CustomerCategoryPreview?>()) {
      return (data != null
              ? _ia0qwq20.CustomerCategoryPreview.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i6g8xgrj.CustomerMenu?>()) {
      return (data != null ? _i6g8xgrj.CustomerMenu.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i15x0mxo.CustomerMenuSection?>()) {
      return (data != null
              ? _i15x0mxo.CustomerMenuSection.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i6iqxieg.CustomerSeatedTable?>()) {
      return (data != null
              ? _i6iqxieg.CustomerSeatedTable.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iga4xgem.CustomerTablePreview?>()) {
      return (data != null
              ? _iga4xgem.CustomerTablePreview.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_irx49b3p.CustomerVenueCard?>()) {
      return (data != null ? _irx49b3p.CustomerVenueCard.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i7jvptbt.CustomerVenueDetail?>()) {
      return (data != null
              ? _i7jvptbt.CustomerVenueDetail.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ifmn6pnl.CustomerVenuePage?>()) {
      return (data != null ? _ifmn6pnl.CustomerVenuePage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_id14pl4h.PlaceErrorCode?>()) {
      return (data != null ? _id14pl4h.PlaceErrorCode.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3rwc79w.PlaceException?>()) {
      return (data != null ? _i3rwc79w.PlaceException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_irmybich.PlaceHit?>()) {
      return (data != null ? _irmybich.PlaceHit.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izbvctbv.EmployeeAccessCreate?>()) {
      return (data != null
              ? _izbvctbv.EmployeeAccessCreate.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ixnbpcjj.EmployeeAccessErrorCode?>()) {
      return (data != null
              ? _ixnbpcjj.EmployeeAccessErrorCode.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ilz0jt85.EmployeeAccessException?>()) {
      return (data != null
              ? _ilz0jt85.EmployeeAccessException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ibeoku4h.EmployeeAccessPage?>()) {
      return (data != null ? _ibeoku4h.EmployeeAccessPage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ifygdwz2.EmployeeAccessUpdate?>()) {
      return (data != null
              ? _ifygdwz2.EmployeeAccessUpdate.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i8t0l2jw.EmployeeAccessView?>()) {
      return (data != null ? _i8t0l2jw.EmployeeAccessView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6nq3709.ArticleCompositionCreate?>()) {
      return (data != null
              ? _i6nq3709.ArticleCompositionCreate.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ibkg9l4z.ArticleCompositionErrorCode?>()) {
      return (data != null
              ? _ibkg9l4z.ArticleCompositionErrorCode.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_if82n88l.ArticleCompositionException?>()) {
      return (data != null
              ? _if82n88l.ArticleCompositionException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ixk584py.ArticleCompositionUpdate?>()) {
      return (data != null
              ? _ixk584py.ArticleCompositionUpdate.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ibgf2aer.ArticleCompositionView?>()) {
      return (data != null
              ? _ibgf2aer.ArticleCompositionView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ii1yylu5.IngredientCreate?>()) {
      return (data != null ? _ii1yylu5.IngredientCreate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i7okswdu.IngredientErrorCode?>()) {
      return (data != null
              ? _i7okswdu.IngredientErrorCode.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i6yqbuhf.IngredientException?>()) {
      return (data != null
              ? _i6yqbuhf.IngredientException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ibw9d571.IngredientPage?>()) {
      return (data != null ? _ibw9d571.IngredientPage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i1tfcnyz.IngredientRestock?>()) {
      return (data != null ? _i1tfcnyz.IngredientRestock.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8smn6k1.IngredientView?>()) {
      return (data != null ? _i8smn6k1.IngredientView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ilqdzk9u.MenuArticleCreate?>()) {
      return (data != null ? _ilqdzk9u.MenuArticleCreate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i5kcaxik.MenuArticleErrorCode?>()) {
      return (data != null
              ? _i5kcaxik.MenuArticleErrorCode.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i2u77dvq.MenuArticleException?>()) {
      return (data != null
              ? _i2u77dvq.MenuArticleException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i0z96yjp.MenuArticleUpdate?>()) {
      return (data != null ? _i0z96yjp.MenuArticleUpdate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_in0m6e44.MenuArticleView?>()) {
      return (data != null ? _in0m6e44.MenuArticleView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3y2wlpl.MenuCategoryCreate?>()) {
      return (data != null ? _i3y2wlpl.MenuCategoryCreate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_if8o71j1.MenuCategoryErrorCode?>()) {
      return (data != null
              ? _if8o71j1.MenuCategoryErrorCode.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_idwl0wi8.MenuCategoryException?>()) {
      return (data != null
              ? _idwl0wi8.MenuCategoryException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_imphhgkl.MenuCategoryPage?>()) {
      return (data != null ? _imphhgkl.MenuCategoryPage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iu0xgttg.MenuCategoryUpdate?>()) {
      return (data != null ? _iu0xgttg.MenuCategoryUpdate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igs74mgr.MenuCategoryView?>()) {
      return (data != null ? _igs74mgr.MenuCategoryView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ipcoxh71.UnitsType?>()) {
      return (data != null ? _ipcoxh71.UnitsType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i9dekkgn.AppNotificationKind?>()) {
      return (data != null
              ? _i9dekkgn.AppNotificationKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ija5hfle.AppNotificationPage?>()) {
      return (data != null
              ? _ija5hfle.AppNotificationPage.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i9qqazvn.AppNotificationView?>()) {
      return (data != null
              ? _i9qqazvn.AppNotificationView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iyh8oqag.NotificationErrorCode?>()) {
      return (data != null
              ? _iyh8oqag.NotificationErrorCode.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ijg4tb97.NotificationException?>()) {
      return (data != null
              ? _ijg4tb97.NotificationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iq3ckjf2.CustomerOrderAppend?>()) {
      return (data != null
              ? _iq3ckjf2.CustomerOrderAppend.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i8sd1sxe.CustomerOrderItem?>()) {
      return (data != null ? _i8sd1sxe.CustomerOrderItem.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ibdj4rsl.CustomerOrderLine?>()) {
      return (data != null ? _ibdj4rsl.CustomerOrderLine.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icbofyty.CustomerOrderLive?>()) {
      return (data != null ? _icbofyty.CustomerOrderLive.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i19z85bh.CustomerOrderPage?>()) {
      return (data != null ? _i19z85bh.CustomerOrderPage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ilng8y1i.CustomerOrderPlace?>()) {
      return (data != null ? _ilng8y1i.CustomerOrderPlace.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ipj20c5x.CustomerOrderSummary?>()) {
      return (data != null
              ? _ipj20c5x.CustomerOrderSummary.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iw1gx7eb.CustomerOrderView?>()) {
      return (data != null ? _iw1gx7eb.CustomerOrderView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ic5jn53k.OrderActorView?>()) {
      return (data != null ? _ic5jn53k.OrderActorView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqdnv1pi.OrderAddItems?>()) {
      return (data != null ? _iqdnv1pi.OrderAddItems.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0e52r5d.OrderBoardEvent?>()) {
      return (data != null ? _i0e52r5d.OrderBoardEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iavokc7u.OrderBoardEventKind?>()) {
      return (data != null
              ? _iavokc7u.OrderBoardEventKind.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iwctrinv.OrderCancellationReason?>()) {
      return (data != null
              ? _iwctrinv.OrderCancellationReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iwmhqcsn.OrderCreate?>()) {
      return (data != null ? _iwmhqcsn.OrderCreate.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iepprhv5.OrderErrorCode?>()) {
      return (data != null ? _iepprhv5.OrderErrorCode.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iumotmt8.OrderException?>()) {
      return (data != null ? _iumotmt8.OrderException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ihzk2s8h.OrderItemCreateLine?>()) {
      return (data != null
              ? _ihzk2s8h.OrderItemCreateLine.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ihsl512g.OrderItemStatus?>()) {
      return (data != null ? _ihsl512g.OrderItemStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8vmkag3.OrderItemStatusUpdate?>()) {
      return (data != null
              ? _i8vmkag3.OrderItemStatusUpdate.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_in19xqkp.OrderItemView?>()) {
      return (data != null ? _in19xqkp.OrderItemView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iyracxy5.OrderPage?>()) {
      return (data != null ? _iyracxy5.OrderPage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iaqxrbm9.OrderStatus?>()) {
      return (data != null ? _iaqxrbm9.OrderStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5x25q0s.OrderView?>()) {
      return (data != null ? _i5x25q0s.OrderView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imgn43b3.BuildingPackAssignmentView?>()) {
      return (data != null
              ? _imgn43b3.BuildingPackAssignmentView.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i48cxm1k.BuildingPackEndReason?>()) {
      return (data != null
              ? _i48cxm1k.BuildingPackEndReason.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_inombaek.BuildingPackView?>()) {
      return (data != null ? _inombaek.BuildingPackView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ilfxay8b.PackBillingPeriod?>()) {
      return (data != null ? _ilfxay8b.PackBillingPeriod.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_it41yevh.PackCapabilities?>()) {
      return (data != null ? _it41yevh.PackCapabilities.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8zaxiah.PackCreate?>()) {
      return (data != null ? _i8zaxiah.PackCreate.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iop7u0ua.PackErrorCode?>()) {
      return (data != null ? _iop7u0ua.PackErrorCode.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2wkabnn.PackException?>()) {
      return (data != null ? _i2wkabnn.PackException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iujtn9zd.PackFeature?>()) {
      return (data != null ? _iujtn9zd.PackFeature.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5b0y4d5.PackPage?>()) {
      return (data != null ? _i5b0y4d5.PackPage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iprelrqf.PackPublicView?>()) {
      return (data != null ? _iprelrqf.PackPublicView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icf9vjmf.PackUpdate?>()) {
      return (data != null ? _icf9vjmf.PackUpdate.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ix8hsdo0.PackView?>()) {
      return (data != null ? _ix8hsdo0.PackView.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i8w5m1f8.CustomerReservationCreate?>()) {
      return (data != null
              ? _i8w5m1f8.CustomerReservationCreate.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iy7p1gx0.ReservationCreate?>()) {
      return (data != null ? _iy7p1gx0.ReservationCreate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8125fsw.ReservationCustomerMatch?>()) {
      return (data != null
              ? _i8125fsw.ReservationCustomerMatch.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ik5ecx68.ReservationErrorCode?>()) {
      return (data != null
              ? _ik5ecx68.ReservationErrorCode.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iog9n1vh.ReservationException?>()) {
      return (data != null
              ? _iog9n1vh.ReservationException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ircxdpx7.ReservationView?>()) {
      return (data != null ? _ircxdpx7.ReservationView.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ij54j0d7.ReservationPhase?>()) {
      return (data != null ? _ij54j0d7.ReservationPhase.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igxvw6d4.ReservationStatus?>()) {
      return (data != null ? _igxvw6d4.ReservationStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_igzxiay6.PlatformStats?>()) {
      return (data != null ? _igzxiay6.PlatformStats.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_icz9v6v9.PublicPackUsage?>()) {
      return (data != null ? _icz9v6v9.PublicPackUsage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i64byz7d.TableFloorStatus?>()) {
      return (data != null ? _i64byz7d.TableFloorStatus.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iuz62fg4.TableListFilter?>()) {
      return (data != null ? _iuz62fg4.TableListFilter.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iui9xd5q.VenueTableCreate?>()) {
      return (data != null ? _iui9xd5q.VenueTableCreate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqjhym86.VenueTableErrorCode?>()) {
      return (data != null
              ? _iqjhym86.VenueTableErrorCode.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iu19bhmp.VenueTableException?>()) {
      return (data != null
              ? _iu19bhmp.VenueTableException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ie883ahu.VenueTableUpdate?>()) {
      return (data != null ? _ie883ahu.VenueTableUpdate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ifz0lfor.VenueTableView?>()) {
      return (data != null ? _ifz0lfor.VenueTableView.fromJson(data) : null)
          as T;
    }
    if (t == List<_inacnd8t.EmployeeView>) {
      return (data as List)
              .map((e) => deserialize<_inacnd8t.EmployeeView>(e))
              .toList()
          as T;
    }
    if (t == List<_im0nv2xr.PlatformPersonView>) {
      return (data as List)
              .map((e) => deserialize<_im0nv2xr.PlatformPersonView>(e))
              .toList()
          as T;
    }
    if (t == List<_ima36n4q.SuperAdminView>) {
      return (data as List)
              .map((e) => deserialize<_ima36n4q.SuperAdminView>(e))
              .toList()
          as T;
    }
    if (t == List<_imgn43b3.BuildingPackAssignmentView>) {
      return (data as List)
              .map((e) => deserialize<_imgn43b3.BuildingPackAssignmentView>(e))
              .toList()
          as T;
    }
    if (t == List<_ig4j3dzf.AdminBuildingView>) {
      return (data as List)
              .map((e) => deserialize<_ig4j3dzf.AdminBuildingView>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i70klpnb.StrictModeStep>) {
      return (data as List)
              .map((e) => deserialize<_i70klpnb.StrictModeStep>(e))
              .toList()
          as T;
    }
    if (t == List<_i9ph7g7s.BuildingView>) {
      return (data as List)
              .map((e) => deserialize<_i9ph7g7s.BuildingView>(e))
              .toList()
          as T;
    }
    if (t == List<_isc.UuidValue>) {
      return (data as List).map((e) => deserialize<_isc.UuidValue>(e)).toList()
          as T;
    }
    if (t == List<_iizck86t.CashRegisterSessionView>) {
      return (data as List)
              .map((e) => deserialize<_iizck86t.CashRegisterSessionView>(e))
              .toList()
          as T;
    }
    if (t == List<_i15x0mxo.CustomerMenuSection>) {
      return (data as List)
              .map((e) => deserialize<_i15x0mxo.CustomerMenuSection>(e))
              .toList()
          as T;
    }
    if (t == List<_ia0qwq20.CustomerCategoryPreview>) {
      return (data as List)
              .map((e) => deserialize<_ia0qwq20.CustomerCategoryPreview>(e))
              .toList()
          as T;
    }
    if (t == List<_ipvj66ag.CustomerArticlePreview>) {
      return (data as List)
              .map((e) => deserialize<_ipvj66ag.CustomerArticlePreview>(e))
              .toList()
          as T;
    }
    if (t == List<_iga4xgem.CustomerTablePreview>) {
      return (data as List)
              .map((e) => deserialize<_iga4xgem.CustomerTablePreview>(e))
              .toList()
          as T;
    }
    if (t == List<_irx49b3p.CustomerVenueCard>) {
      return (data as List)
              .map((e) => deserialize<_irx49b3p.CustomerVenueCard>(e))
              .toList()
          as T;
    }
    if (t == List<_i8t0l2jw.EmployeeAccessView>) {
      return (data as List)
              .map((e) => deserialize<_i8t0l2jw.EmployeeAccessView>(e))
              .toList()
          as T;
    }
    if (t == List<_i8smn6k1.IngredientView>) {
      return (data as List)
              .map((e) => deserialize<_i8smn6k1.IngredientView>(e))
              .toList()
          as T;
    }
    if (t == List<_igs74mgr.MenuCategoryView>) {
      return (data as List)
              .map((e) => deserialize<_igs74mgr.MenuCategoryView>(e))
              .toList()
          as T;
    }
    if (t == List<_i9qqazvn.AppNotificationView>) {
      return (data as List)
              .map((e) => deserialize<_i9qqazvn.AppNotificationView>(e))
              .toList()
          as T;
    }
    if (t == List<_i8sd1sxe.CustomerOrderItem>) {
      return (data as List)
              .map((e) => deserialize<_i8sd1sxe.CustomerOrderItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ipj20c5x.CustomerOrderSummary>) {
      return (data as List)
              .map((e) => deserialize<_ipj20c5x.CustomerOrderSummary>(e))
              .toList()
          as T;
    }
    if (t == List<_ibdj4rsl.CustomerOrderLine>) {
      return (data as List)
              .map((e) => deserialize<_ibdj4rsl.CustomerOrderLine>(e))
              .toList()
          as T;
    }
    if (t == List<_ihzk2s8h.OrderItemCreateLine>) {
      return (data as List)
              .map((e) => deserialize<_ihzk2s8h.OrderItemCreateLine>(e))
              .toList()
          as T;
    }
    if (t == List<_i5x25q0s.OrderView>) {
      return (data as List)
              .map((e) => deserialize<_i5x25q0s.OrderView>(e))
              .toList()
          as T;
    }
    if (t == List<_in19xqkp.OrderItemView>) {
      return (data as List)
              .map((e) => deserialize<_in19xqkp.OrderItemView>(e))
              .toList()
          as T;
    }
    if (t == List<_ix8hsdo0.PackView>) {
      return (data as List)
              .map((e) => deserialize<_ix8hsdo0.PackView>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_icz9v6v9.PublicPackUsage>) {
      return (data as List)
              .map((e) => deserialize<_icz9v6v9.PublicPackUsage>(e))
              .toList()
          as T;
    }
    if (t == List<_iebf7xye.CountryBuildingStat>) {
      return (data as List)
              .map((e) => deserialize<_iebf7xye.CountryBuildingStat>(e))
              .toList()
          as T;
    }
    if (t == List<_ijgfn5qw.PlaceHit>) {
      return (data as List)
              .map((e) => deserialize<_ijgfn5qw.PlaceHit>(e))
              .toList()
          as T;
    }
    if (t == List<_ier7rmyd.ArticleCompositionView>) {
      return (data as List)
              .map((e) => deserialize<_ier7rmyd.ArticleCompositionView>(e))
              .toList()
          as T;
    }
    if (t == List<_i8rrzffs.MenuArticleView>) {
      return (data as List)
              .map((e) => deserialize<_i8rrzffs.MenuArticleView>(e))
              .toList()
          as T;
    }
    if (t == List<_ir1kads3.PackPublicView>) {
      return (data as List)
              .map((e) => deserialize<_ir1kads3.PackPublicView>(e))
              .toList()
          as T;
    }
    if (t == List<_ixub33vy.ReservationView>) {
      return (data as List)
              .map((e) => deserialize<_ixub33vy.ReservationView>(e))
              .toList()
          as T;
    }
    if (t == List<_isc.UuidValue>) {
      return (data as List).map((e) => deserialize<_isc.UuidValue>(e)).toList()
          as T;
    }
    if (t == List<_io69v53p.ReservationCustomerMatch>) {
      return (data as List)
              .map((e) => deserialize<_io69v53p.ReservationCustomerMatch>(e))
              .toList()
          as T;
    }
    if (t == List<_ihz72ioq.VenueTableView>) {
      return (data as List)
              .map((e) => deserialize<_ihz72ioq.VenueTableView>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ipvvun4w.AccountErrorCode => 'AccountErrorCode',
      _ivr1zpxc.AccountException => 'AccountException',
      _ik5d360v.ActorType => 'ActorType',
      _ihcr17cc.AuthTokenResult => 'AuthTokenResult',
      _iavw4tqb.ChangePasswordRequest => 'ChangePasswordRequest',
      _ith71up9.CustomerSessionView => 'CustomerSessionView',
      _ibcfczkm.EmailLoginRequest => 'EmailLoginRequest',
      _iokpa1pa.EmailRegisterCreate => 'EmailRegisterCreate',
      _iubn3z7h.EmployeeCreate => 'EmployeeCreate',
      _iish3ytj.EmployeePage => 'EmployeePage',
      _i5opmp1h.EmployeeSessionView => 'EmployeeSessionView',
      _i08axu9z.EmployeeUpdate => 'EmployeeUpdate',
      _inacnd8t.EmployeeView => 'EmployeeView',
      _isqlfqk2.OwnerSessionView => 'OwnerSessionView',
      _i9u54egm.PasswordResetConfirm => 'PasswordResetConfirm',
      _in4l34z2.PasswordResetRequest => 'PasswordResetRequest',
      _ixrmg4rs.PasswordResetRequestResult => 'PasswordResetRequestResult',
      _i299iuwl.PlatformPersonPage => 'PlatformPersonPage',
      _im0nv2xr.PlatformPersonView => 'PlatformPersonView',
      _iul4y12k.ProfileUpdate => 'ProfileUpdate',
      _ieisqlnm.SuperAdminCreate => 'SuperAdminCreate',
      _iwurmzek.SuperAdminPage => 'SuperAdminPage',
      _i4itilxd.SuperAdminSessionView => 'SuperAdminSessionView',
      _iccfx1hz.SuperAdminUpdate => 'SuperAdminUpdate',
      _ima36n4q.SuperAdminView => 'SuperAdminView',
      _i4npd3dl.UsernameLoginRequest => 'UsernameLoginRequest',
      _imz5zx1p.AdminBuildingDetail => 'AdminBuildingDetail',
      _i2fmmvbz.AdminBuildingPage => 'AdminBuildingPage',
      _ig4j3dzf.AdminBuildingView => 'AdminBuildingView',
      _i8mj84pm.BuildingCreate => 'BuildingCreate',
      _ip56joo9.BuildingErrorCode => 'BuildingErrorCode',
      _ihbyyehn.BuildingException => 'BuildingException',
      _istreh1i.BuildingPage => 'BuildingPage',
      _irbupqdx.BuildingUpdate => 'BuildingUpdate',
      _i9ph7g7s.BuildingView => 'BuildingView',
      _i92kzdia.CountryBuildingStat => 'CountryBuildingStat',
      _i70klpnb.StrictModeStep => 'StrictModeStep',
      _iaxenp5f.CashRegisterStatus => 'CashRegisterStatus',
      _i0y3mhs7.CashRegisterErrorCode => 'CashRegisterErrorCode',
      _is7gj7rh.CashRegisterException => 'CashRegisterException',
      _iyf5p5aa.CashRegisterPage => 'CashRegisterPage',
      _iizck86t.CashRegisterSessionView => 'CashRegisterSessionView',
      _ie6zmm67.DashboardSummary => 'DashboardSummary',
      _ipvj66ag.CustomerArticlePreview => 'CustomerArticlePreview',
      _ia0qwq20.CustomerCategoryPreview => 'CustomerCategoryPreview',
      _i6g8xgrj.CustomerMenu => 'CustomerMenu',
      _i15x0mxo.CustomerMenuSection => 'CustomerMenuSection',
      _i6iqxieg.CustomerSeatedTable => 'CustomerSeatedTable',
      _iga4xgem.CustomerTablePreview => 'CustomerTablePreview',
      _irx49b3p.CustomerVenueCard => 'CustomerVenueCard',
      _i7jvptbt.CustomerVenueDetail => 'CustomerVenueDetail',
      _ifmn6pnl.CustomerVenuePage => 'CustomerVenuePage',
      _id14pl4h.PlaceErrorCode => 'PlaceErrorCode',
      _i3rwc79w.PlaceException => 'PlaceException',
      _irmybich.PlaceHit => 'PlaceHit',
      _izbvctbv.EmployeeAccessCreate => 'EmployeeAccessCreate',
      _ixnbpcjj.EmployeeAccessErrorCode => 'EmployeeAccessErrorCode',
      _ilz0jt85.EmployeeAccessException => 'EmployeeAccessException',
      _ibeoku4h.EmployeeAccessPage => 'EmployeeAccessPage',
      _ifygdwz2.EmployeeAccessUpdate => 'EmployeeAccessUpdate',
      _i8t0l2jw.EmployeeAccessView => 'EmployeeAccessView',
      _i6nq3709.ArticleCompositionCreate => 'ArticleCompositionCreate',
      _ibkg9l4z.ArticleCompositionErrorCode => 'ArticleCompositionErrorCode',
      _if82n88l.ArticleCompositionException => 'ArticleCompositionException',
      _ixk584py.ArticleCompositionUpdate => 'ArticleCompositionUpdate',
      _ibgf2aer.ArticleCompositionView => 'ArticleCompositionView',
      _ii1yylu5.IngredientCreate => 'IngredientCreate',
      _i7okswdu.IngredientErrorCode => 'IngredientErrorCode',
      _i6yqbuhf.IngredientException => 'IngredientException',
      _ibw9d571.IngredientPage => 'IngredientPage',
      _i1tfcnyz.IngredientRestock => 'IngredientRestock',
      _i8smn6k1.IngredientView => 'IngredientView',
      _ilqdzk9u.MenuArticleCreate => 'MenuArticleCreate',
      _i5kcaxik.MenuArticleErrorCode => 'MenuArticleErrorCode',
      _i2u77dvq.MenuArticleException => 'MenuArticleException',
      _i0z96yjp.MenuArticleUpdate => 'MenuArticleUpdate',
      _in0m6e44.MenuArticleView => 'MenuArticleView',
      _i3y2wlpl.MenuCategoryCreate => 'MenuCategoryCreate',
      _if8o71j1.MenuCategoryErrorCode => 'MenuCategoryErrorCode',
      _idwl0wi8.MenuCategoryException => 'MenuCategoryException',
      _imphhgkl.MenuCategoryPage => 'MenuCategoryPage',
      _iu0xgttg.MenuCategoryUpdate => 'MenuCategoryUpdate',
      _igs74mgr.MenuCategoryView => 'MenuCategoryView',
      _ipcoxh71.UnitsType => 'UnitsType',
      _i9dekkgn.AppNotificationKind => 'AppNotificationKind',
      _ija5hfle.AppNotificationPage => 'AppNotificationPage',
      _i9qqazvn.AppNotificationView => 'AppNotificationView',
      _iyh8oqag.NotificationErrorCode => 'NotificationErrorCode',
      _ijg4tb97.NotificationException => 'NotificationException',
      _iq3ckjf2.CustomerOrderAppend => 'CustomerOrderAppend',
      _i8sd1sxe.CustomerOrderItem => 'CustomerOrderItem',
      _ibdj4rsl.CustomerOrderLine => 'CustomerOrderLine',
      _icbofyty.CustomerOrderLive => 'CustomerOrderLive',
      _i19z85bh.CustomerOrderPage => 'CustomerOrderPage',
      _ilng8y1i.CustomerOrderPlace => 'CustomerOrderPlace',
      _ipj20c5x.CustomerOrderSummary => 'CustomerOrderSummary',
      _iw1gx7eb.CustomerOrderView => 'CustomerOrderView',
      _ic5jn53k.OrderActorView => 'OrderActorView',
      _iqdnv1pi.OrderAddItems => 'OrderAddItems',
      _i0e52r5d.OrderBoardEvent => 'OrderBoardEvent',
      _iavokc7u.OrderBoardEventKind => 'OrderBoardEventKind',
      _iwctrinv.OrderCancellationReason => 'OrderCancellationReason',
      _iwmhqcsn.OrderCreate => 'OrderCreate',
      _iepprhv5.OrderErrorCode => 'OrderErrorCode',
      _iumotmt8.OrderException => 'OrderException',
      _ihzk2s8h.OrderItemCreateLine => 'OrderItemCreateLine',
      _ihsl512g.OrderItemStatus => 'OrderItemStatus',
      _i8vmkag3.OrderItemStatusUpdate => 'OrderItemStatusUpdate',
      _in19xqkp.OrderItemView => 'OrderItemView',
      _iyracxy5.OrderPage => 'OrderPage',
      _iaqxrbm9.OrderStatus => 'OrderStatus',
      _i5x25q0s.OrderView => 'OrderView',
      _imgn43b3.BuildingPackAssignmentView => 'BuildingPackAssignmentView',
      _i48cxm1k.BuildingPackEndReason => 'BuildingPackEndReason',
      _inombaek.BuildingPackView => 'BuildingPackView',
      _ilfxay8b.PackBillingPeriod => 'PackBillingPeriod',
      _it41yevh.PackCapabilities => 'PackCapabilities',
      _i8zaxiah.PackCreate => 'PackCreate',
      _iop7u0ua.PackErrorCode => 'PackErrorCode',
      _i2wkabnn.PackException => 'PackException',
      _iujtn9zd.PackFeature => 'PackFeature',
      _i5b0y4d5.PackPage => 'PackPage',
      _iprelrqf.PackPublicView => 'PackPublicView',
      _icf9vjmf.PackUpdate => 'PackUpdate',
      _ix8hsdo0.PackView => 'PackView',
      _i8w5m1f8.CustomerReservationCreate => 'CustomerReservationCreate',
      _iy7p1gx0.ReservationCreate => 'ReservationCreate',
      _i8125fsw.ReservationCustomerMatch => 'ReservationCustomerMatch',
      _ik5ecx68.ReservationErrorCode => 'ReservationErrorCode',
      _iog9n1vh.ReservationException => 'ReservationException',
      _ircxdpx7.ReservationView => 'ReservationView',
      _ij54j0d7.ReservationPhase => 'ReservationPhase',
      _igxvw6d4.ReservationStatus => 'ReservationStatus',
      _igzxiay6.PlatformStats => 'PlatformStats',
      _icz9v6v9.PublicPackUsage => 'PublicPackUsage',
      _i64byz7d.TableFloorStatus => 'TableFloorStatus',
      _iuz62fg4.TableListFilter => 'TableListFilter',
      _iui9xd5q.VenueTableCreate => 'VenueTableCreate',
      _iqjhym86.VenueTableErrorCode => 'VenueTableErrorCode',
      _iu19bhmp.VenueTableException => 'VenueTableException',
      _ie883ahu.VenueTableUpdate => 'VenueTableUpdate',
      _ifz0lfor.VenueTableView => 'VenueTableView',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('sip_sync.', '');
    }

    switch (data) {
      case _ipvvun4w.AccountErrorCode():
        return 'AccountErrorCode';
      case _ivr1zpxc.AccountException():
        return 'AccountException';
      case _ik5d360v.ActorType():
        return 'ActorType';
      case _ihcr17cc.AuthTokenResult():
        return 'AuthTokenResult';
      case _iavw4tqb.ChangePasswordRequest():
        return 'ChangePasswordRequest';
      case _ith71up9.CustomerSessionView():
        return 'CustomerSessionView';
      case _ibcfczkm.EmailLoginRequest():
        return 'EmailLoginRequest';
      case _iokpa1pa.EmailRegisterCreate():
        return 'EmailRegisterCreate';
      case _iubn3z7h.EmployeeCreate():
        return 'EmployeeCreate';
      case _iish3ytj.EmployeePage():
        return 'EmployeePage';
      case _i5opmp1h.EmployeeSessionView():
        return 'EmployeeSessionView';
      case _i08axu9z.EmployeeUpdate():
        return 'EmployeeUpdate';
      case _inacnd8t.EmployeeView():
        return 'EmployeeView';
      case _isqlfqk2.OwnerSessionView():
        return 'OwnerSessionView';
      case _i9u54egm.PasswordResetConfirm():
        return 'PasswordResetConfirm';
      case _in4l34z2.PasswordResetRequest():
        return 'PasswordResetRequest';
      case _ixrmg4rs.PasswordResetRequestResult():
        return 'PasswordResetRequestResult';
      case _i299iuwl.PlatformPersonPage():
        return 'PlatformPersonPage';
      case _im0nv2xr.PlatformPersonView():
        return 'PlatformPersonView';
      case _iul4y12k.ProfileUpdate():
        return 'ProfileUpdate';
      case _ieisqlnm.SuperAdminCreate():
        return 'SuperAdminCreate';
      case _iwurmzek.SuperAdminPage():
        return 'SuperAdminPage';
      case _i4itilxd.SuperAdminSessionView():
        return 'SuperAdminSessionView';
      case _iccfx1hz.SuperAdminUpdate():
        return 'SuperAdminUpdate';
      case _ima36n4q.SuperAdminView():
        return 'SuperAdminView';
      case _i4npd3dl.UsernameLoginRequest():
        return 'UsernameLoginRequest';
      case _imz5zx1p.AdminBuildingDetail():
        return 'AdminBuildingDetail';
      case _i2fmmvbz.AdminBuildingPage():
        return 'AdminBuildingPage';
      case _ig4j3dzf.AdminBuildingView():
        return 'AdminBuildingView';
      case _i8mj84pm.BuildingCreate():
        return 'BuildingCreate';
      case _ip56joo9.BuildingErrorCode():
        return 'BuildingErrorCode';
      case _ihbyyehn.BuildingException():
        return 'BuildingException';
      case _istreh1i.BuildingPage():
        return 'BuildingPage';
      case _irbupqdx.BuildingUpdate():
        return 'BuildingUpdate';
      case _i9ph7g7s.BuildingView():
        return 'BuildingView';
      case _i92kzdia.CountryBuildingStat():
        return 'CountryBuildingStat';
      case _i70klpnb.StrictModeStep():
        return 'StrictModeStep';
      case _iaxenp5f.CashRegisterStatus():
        return 'CashRegisterStatus';
      case _i0y3mhs7.CashRegisterErrorCode():
        return 'CashRegisterErrorCode';
      case _is7gj7rh.CashRegisterException():
        return 'CashRegisterException';
      case _iyf5p5aa.CashRegisterPage():
        return 'CashRegisterPage';
      case _iizck86t.CashRegisterSessionView():
        return 'CashRegisterSessionView';
      case _ie6zmm67.DashboardSummary():
        return 'DashboardSummary';
      case _ipvj66ag.CustomerArticlePreview():
        return 'CustomerArticlePreview';
      case _ia0qwq20.CustomerCategoryPreview():
        return 'CustomerCategoryPreview';
      case _i6g8xgrj.CustomerMenu():
        return 'CustomerMenu';
      case _i15x0mxo.CustomerMenuSection():
        return 'CustomerMenuSection';
      case _i6iqxieg.CustomerSeatedTable():
        return 'CustomerSeatedTable';
      case _iga4xgem.CustomerTablePreview():
        return 'CustomerTablePreview';
      case _irx49b3p.CustomerVenueCard():
        return 'CustomerVenueCard';
      case _i7jvptbt.CustomerVenueDetail():
        return 'CustomerVenueDetail';
      case _ifmn6pnl.CustomerVenuePage():
        return 'CustomerVenuePage';
      case _id14pl4h.PlaceErrorCode():
        return 'PlaceErrorCode';
      case _i3rwc79w.PlaceException():
        return 'PlaceException';
      case _irmybich.PlaceHit():
        return 'PlaceHit';
      case _izbvctbv.EmployeeAccessCreate():
        return 'EmployeeAccessCreate';
      case _ixnbpcjj.EmployeeAccessErrorCode():
        return 'EmployeeAccessErrorCode';
      case _ilz0jt85.EmployeeAccessException():
        return 'EmployeeAccessException';
      case _ibeoku4h.EmployeeAccessPage():
        return 'EmployeeAccessPage';
      case _ifygdwz2.EmployeeAccessUpdate():
        return 'EmployeeAccessUpdate';
      case _i8t0l2jw.EmployeeAccessView():
        return 'EmployeeAccessView';
      case _i6nq3709.ArticleCompositionCreate():
        return 'ArticleCompositionCreate';
      case _ibkg9l4z.ArticleCompositionErrorCode():
        return 'ArticleCompositionErrorCode';
      case _if82n88l.ArticleCompositionException():
        return 'ArticleCompositionException';
      case _ixk584py.ArticleCompositionUpdate():
        return 'ArticleCompositionUpdate';
      case _ibgf2aer.ArticleCompositionView():
        return 'ArticleCompositionView';
      case _ii1yylu5.IngredientCreate():
        return 'IngredientCreate';
      case _i7okswdu.IngredientErrorCode():
        return 'IngredientErrorCode';
      case _i6yqbuhf.IngredientException():
        return 'IngredientException';
      case _ibw9d571.IngredientPage():
        return 'IngredientPage';
      case _i1tfcnyz.IngredientRestock():
        return 'IngredientRestock';
      case _i8smn6k1.IngredientView():
        return 'IngredientView';
      case _ilqdzk9u.MenuArticleCreate():
        return 'MenuArticleCreate';
      case _i5kcaxik.MenuArticleErrorCode():
        return 'MenuArticleErrorCode';
      case _i2u77dvq.MenuArticleException():
        return 'MenuArticleException';
      case _i0z96yjp.MenuArticleUpdate():
        return 'MenuArticleUpdate';
      case _in0m6e44.MenuArticleView():
        return 'MenuArticleView';
      case _i3y2wlpl.MenuCategoryCreate():
        return 'MenuCategoryCreate';
      case _if8o71j1.MenuCategoryErrorCode():
        return 'MenuCategoryErrorCode';
      case _idwl0wi8.MenuCategoryException():
        return 'MenuCategoryException';
      case _imphhgkl.MenuCategoryPage():
        return 'MenuCategoryPage';
      case _iu0xgttg.MenuCategoryUpdate():
        return 'MenuCategoryUpdate';
      case _igs74mgr.MenuCategoryView():
        return 'MenuCategoryView';
      case _ipcoxh71.UnitsType():
        return 'UnitsType';
      case _i9dekkgn.AppNotificationKind():
        return 'AppNotificationKind';
      case _ija5hfle.AppNotificationPage():
        return 'AppNotificationPage';
      case _i9qqazvn.AppNotificationView():
        return 'AppNotificationView';
      case _iyh8oqag.NotificationErrorCode():
        return 'NotificationErrorCode';
      case _ijg4tb97.NotificationException():
        return 'NotificationException';
      case _iq3ckjf2.CustomerOrderAppend():
        return 'CustomerOrderAppend';
      case _i8sd1sxe.CustomerOrderItem():
        return 'CustomerOrderItem';
      case _ibdj4rsl.CustomerOrderLine():
        return 'CustomerOrderLine';
      case _icbofyty.CustomerOrderLive():
        return 'CustomerOrderLive';
      case _i19z85bh.CustomerOrderPage():
        return 'CustomerOrderPage';
      case _ilng8y1i.CustomerOrderPlace():
        return 'CustomerOrderPlace';
      case _ipj20c5x.CustomerOrderSummary():
        return 'CustomerOrderSummary';
      case _iw1gx7eb.CustomerOrderView():
        return 'CustomerOrderView';
      case _ic5jn53k.OrderActorView():
        return 'OrderActorView';
      case _iqdnv1pi.OrderAddItems():
        return 'OrderAddItems';
      case _i0e52r5d.OrderBoardEvent():
        return 'OrderBoardEvent';
      case _iavokc7u.OrderBoardEventKind():
        return 'OrderBoardEventKind';
      case _iwctrinv.OrderCancellationReason():
        return 'OrderCancellationReason';
      case _iwmhqcsn.OrderCreate():
        return 'OrderCreate';
      case _iepprhv5.OrderErrorCode():
        return 'OrderErrorCode';
      case _iumotmt8.OrderException():
        return 'OrderException';
      case _ihzk2s8h.OrderItemCreateLine():
        return 'OrderItemCreateLine';
      case _ihsl512g.OrderItemStatus():
        return 'OrderItemStatus';
      case _i8vmkag3.OrderItemStatusUpdate():
        return 'OrderItemStatusUpdate';
      case _in19xqkp.OrderItemView():
        return 'OrderItemView';
      case _iyracxy5.OrderPage():
        return 'OrderPage';
      case _iaqxrbm9.OrderStatus():
        return 'OrderStatus';
      case _i5x25q0s.OrderView():
        return 'OrderView';
      case _imgn43b3.BuildingPackAssignmentView():
        return 'BuildingPackAssignmentView';
      case _i48cxm1k.BuildingPackEndReason():
        return 'BuildingPackEndReason';
      case _inombaek.BuildingPackView():
        return 'BuildingPackView';
      case _ilfxay8b.PackBillingPeriod():
        return 'PackBillingPeriod';
      case _it41yevh.PackCapabilities():
        return 'PackCapabilities';
      case _i8zaxiah.PackCreate():
        return 'PackCreate';
      case _iop7u0ua.PackErrorCode():
        return 'PackErrorCode';
      case _i2wkabnn.PackException():
        return 'PackException';
      case _iujtn9zd.PackFeature():
        return 'PackFeature';
      case _i5b0y4d5.PackPage():
        return 'PackPage';
      case _iprelrqf.PackPublicView():
        return 'PackPublicView';
      case _icf9vjmf.PackUpdate():
        return 'PackUpdate';
      case _ix8hsdo0.PackView():
        return 'PackView';
      case _i8w5m1f8.CustomerReservationCreate():
        return 'CustomerReservationCreate';
      case _iy7p1gx0.ReservationCreate():
        return 'ReservationCreate';
      case _i8125fsw.ReservationCustomerMatch():
        return 'ReservationCustomerMatch';
      case _ik5ecx68.ReservationErrorCode():
        return 'ReservationErrorCode';
      case _iog9n1vh.ReservationException():
        return 'ReservationException';
      case _ircxdpx7.ReservationView():
        return 'ReservationView';
      case _ij54j0d7.ReservationPhase():
        return 'ReservationPhase';
      case _igxvw6d4.ReservationStatus():
        return 'ReservationStatus';
      case _igzxiay6.PlatformStats():
        return 'PlatformStats';
      case _icz9v6v9.PublicPackUsage():
        return 'PublicPackUsage';
      case _i64byz7d.TableFloorStatus():
        return 'TableFloorStatus';
      case _iuz62fg4.TableListFilter():
        return 'TableListFilter';
      case _iui9xd5q.VenueTableCreate():
        return 'VenueTableCreate';
      case _iqjhym86.VenueTableErrorCode():
        return 'VenueTableErrorCode';
      case _iu19bhmp.VenueTableException():
        return 'VenueTableException';
      case _ie883ahu.VenueTableUpdate():
        return 'VenueTableUpdate';
      case _ifz0lfor.VenueTableView():
        return 'VenueTableView';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AccountErrorCode') {
      return deserialize<_ipvvun4w.AccountErrorCode>(data['data']);
    }
    if (dataClassName == 'AccountException') {
      return deserialize<_ivr1zpxc.AccountException>(data['data']);
    }
    if (dataClassName == 'ActorType') {
      return deserialize<_ik5d360v.ActorType>(data['data']);
    }
    if (dataClassName == 'AuthTokenResult') {
      return deserialize<_ihcr17cc.AuthTokenResult>(data['data']);
    }
    if (dataClassName == 'ChangePasswordRequest') {
      return deserialize<_iavw4tqb.ChangePasswordRequest>(data['data']);
    }
    if (dataClassName == 'CustomerSessionView') {
      return deserialize<_ith71up9.CustomerSessionView>(data['data']);
    }
    if (dataClassName == 'EmailLoginRequest') {
      return deserialize<_ibcfczkm.EmailLoginRequest>(data['data']);
    }
    if (dataClassName == 'EmailRegisterCreate') {
      return deserialize<_iokpa1pa.EmailRegisterCreate>(data['data']);
    }
    if (dataClassName == 'EmployeeCreate') {
      return deserialize<_iubn3z7h.EmployeeCreate>(data['data']);
    }
    if (dataClassName == 'EmployeePage') {
      return deserialize<_iish3ytj.EmployeePage>(data['data']);
    }
    if (dataClassName == 'EmployeeSessionView') {
      return deserialize<_i5opmp1h.EmployeeSessionView>(data['data']);
    }
    if (dataClassName == 'EmployeeUpdate') {
      return deserialize<_i08axu9z.EmployeeUpdate>(data['data']);
    }
    if (dataClassName == 'EmployeeView') {
      return deserialize<_inacnd8t.EmployeeView>(data['data']);
    }
    if (dataClassName == 'OwnerSessionView') {
      return deserialize<_isqlfqk2.OwnerSessionView>(data['data']);
    }
    if (dataClassName == 'PasswordResetConfirm') {
      return deserialize<_i9u54egm.PasswordResetConfirm>(data['data']);
    }
    if (dataClassName == 'PasswordResetRequest') {
      return deserialize<_in4l34z2.PasswordResetRequest>(data['data']);
    }
    if (dataClassName == 'PasswordResetRequestResult') {
      return deserialize<_ixrmg4rs.PasswordResetRequestResult>(data['data']);
    }
    if (dataClassName == 'PlatformPersonPage') {
      return deserialize<_i299iuwl.PlatformPersonPage>(data['data']);
    }
    if (dataClassName == 'PlatformPersonView') {
      return deserialize<_im0nv2xr.PlatformPersonView>(data['data']);
    }
    if (dataClassName == 'ProfileUpdate') {
      return deserialize<_iul4y12k.ProfileUpdate>(data['data']);
    }
    if (dataClassName == 'SuperAdminCreate') {
      return deserialize<_ieisqlnm.SuperAdminCreate>(data['data']);
    }
    if (dataClassName == 'SuperAdminPage') {
      return deserialize<_iwurmzek.SuperAdminPage>(data['data']);
    }
    if (dataClassName == 'SuperAdminSessionView') {
      return deserialize<_i4itilxd.SuperAdminSessionView>(data['data']);
    }
    if (dataClassName == 'SuperAdminUpdate') {
      return deserialize<_iccfx1hz.SuperAdminUpdate>(data['data']);
    }
    if (dataClassName == 'SuperAdminView') {
      return deserialize<_ima36n4q.SuperAdminView>(data['data']);
    }
    if (dataClassName == 'UsernameLoginRequest') {
      return deserialize<_i4npd3dl.UsernameLoginRequest>(data['data']);
    }
    if (dataClassName == 'AdminBuildingDetail') {
      return deserialize<_imz5zx1p.AdminBuildingDetail>(data['data']);
    }
    if (dataClassName == 'AdminBuildingPage') {
      return deserialize<_i2fmmvbz.AdminBuildingPage>(data['data']);
    }
    if (dataClassName == 'AdminBuildingView') {
      return deserialize<_ig4j3dzf.AdminBuildingView>(data['data']);
    }
    if (dataClassName == 'BuildingCreate') {
      return deserialize<_i8mj84pm.BuildingCreate>(data['data']);
    }
    if (dataClassName == 'BuildingErrorCode') {
      return deserialize<_ip56joo9.BuildingErrorCode>(data['data']);
    }
    if (dataClassName == 'BuildingException') {
      return deserialize<_ihbyyehn.BuildingException>(data['data']);
    }
    if (dataClassName == 'BuildingPage') {
      return deserialize<_istreh1i.BuildingPage>(data['data']);
    }
    if (dataClassName == 'BuildingUpdate') {
      return deserialize<_irbupqdx.BuildingUpdate>(data['data']);
    }
    if (dataClassName == 'BuildingView') {
      return deserialize<_i9ph7g7s.BuildingView>(data['data']);
    }
    if (dataClassName == 'CountryBuildingStat') {
      return deserialize<_i92kzdia.CountryBuildingStat>(data['data']);
    }
    if (dataClassName == 'StrictModeStep') {
      return deserialize<_i70klpnb.StrictModeStep>(data['data']);
    }
    if (dataClassName == 'CashRegisterStatus') {
      return deserialize<_iaxenp5f.CashRegisterStatus>(data['data']);
    }
    if (dataClassName == 'CashRegisterErrorCode') {
      return deserialize<_i0y3mhs7.CashRegisterErrorCode>(data['data']);
    }
    if (dataClassName == 'CashRegisterException') {
      return deserialize<_is7gj7rh.CashRegisterException>(data['data']);
    }
    if (dataClassName == 'CashRegisterPage') {
      return deserialize<_iyf5p5aa.CashRegisterPage>(data['data']);
    }
    if (dataClassName == 'CashRegisterSessionView') {
      return deserialize<_iizck86t.CashRegisterSessionView>(data['data']);
    }
    if (dataClassName == 'DashboardSummary') {
      return deserialize<_ie6zmm67.DashboardSummary>(data['data']);
    }
    if (dataClassName == 'CustomerArticlePreview') {
      return deserialize<_ipvj66ag.CustomerArticlePreview>(data['data']);
    }
    if (dataClassName == 'CustomerCategoryPreview') {
      return deserialize<_ia0qwq20.CustomerCategoryPreview>(data['data']);
    }
    if (dataClassName == 'CustomerMenu') {
      return deserialize<_i6g8xgrj.CustomerMenu>(data['data']);
    }
    if (dataClassName == 'CustomerMenuSection') {
      return deserialize<_i15x0mxo.CustomerMenuSection>(data['data']);
    }
    if (dataClassName == 'CustomerSeatedTable') {
      return deserialize<_i6iqxieg.CustomerSeatedTable>(data['data']);
    }
    if (dataClassName == 'CustomerTablePreview') {
      return deserialize<_iga4xgem.CustomerTablePreview>(data['data']);
    }
    if (dataClassName == 'CustomerVenueCard') {
      return deserialize<_irx49b3p.CustomerVenueCard>(data['data']);
    }
    if (dataClassName == 'CustomerVenueDetail') {
      return deserialize<_i7jvptbt.CustomerVenueDetail>(data['data']);
    }
    if (dataClassName == 'CustomerVenuePage') {
      return deserialize<_ifmn6pnl.CustomerVenuePage>(data['data']);
    }
    if (dataClassName == 'PlaceErrorCode') {
      return deserialize<_id14pl4h.PlaceErrorCode>(data['data']);
    }
    if (dataClassName == 'PlaceException') {
      return deserialize<_i3rwc79w.PlaceException>(data['data']);
    }
    if (dataClassName == 'PlaceHit') {
      return deserialize<_irmybich.PlaceHit>(data['data']);
    }
    if (dataClassName == 'EmployeeAccessCreate') {
      return deserialize<_izbvctbv.EmployeeAccessCreate>(data['data']);
    }
    if (dataClassName == 'EmployeeAccessErrorCode') {
      return deserialize<_ixnbpcjj.EmployeeAccessErrorCode>(data['data']);
    }
    if (dataClassName == 'EmployeeAccessException') {
      return deserialize<_ilz0jt85.EmployeeAccessException>(data['data']);
    }
    if (dataClassName == 'EmployeeAccessPage') {
      return deserialize<_ibeoku4h.EmployeeAccessPage>(data['data']);
    }
    if (dataClassName == 'EmployeeAccessUpdate') {
      return deserialize<_ifygdwz2.EmployeeAccessUpdate>(data['data']);
    }
    if (dataClassName == 'EmployeeAccessView') {
      return deserialize<_i8t0l2jw.EmployeeAccessView>(data['data']);
    }
    if (dataClassName == 'ArticleCompositionCreate') {
      return deserialize<_i6nq3709.ArticleCompositionCreate>(data['data']);
    }
    if (dataClassName == 'ArticleCompositionErrorCode') {
      return deserialize<_ibkg9l4z.ArticleCompositionErrorCode>(data['data']);
    }
    if (dataClassName == 'ArticleCompositionException') {
      return deserialize<_if82n88l.ArticleCompositionException>(data['data']);
    }
    if (dataClassName == 'ArticleCompositionUpdate') {
      return deserialize<_ixk584py.ArticleCompositionUpdate>(data['data']);
    }
    if (dataClassName == 'ArticleCompositionView') {
      return deserialize<_ibgf2aer.ArticleCompositionView>(data['data']);
    }
    if (dataClassName == 'IngredientCreate') {
      return deserialize<_ii1yylu5.IngredientCreate>(data['data']);
    }
    if (dataClassName == 'IngredientErrorCode') {
      return deserialize<_i7okswdu.IngredientErrorCode>(data['data']);
    }
    if (dataClassName == 'IngredientException') {
      return deserialize<_i6yqbuhf.IngredientException>(data['data']);
    }
    if (dataClassName == 'IngredientPage') {
      return deserialize<_ibw9d571.IngredientPage>(data['data']);
    }
    if (dataClassName == 'IngredientRestock') {
      return deserialize<_i1tfcnyz.IngredientRestock>(data['data']);
    }
    if (dataClassName == 'IngredientView') {
      return deserialize<_i8smn6k1.IngredientView>(data['data']);
    }
    if (dataClassName == 'MenuArticleCreate') {
      return deserialize<_ilqdzk9u.MenuArticleCreate>(data['data']);
    }
    if (dataClassName == 'MenuArticleErrorCode') {
      return deserialize<_i5kcaxik.MenuArticleErrorCode>(data['data']);
    }
    if (dataClassName == 'MenuArticleException') {
      return deserialize<_i2u77dvq.MenuArticleException>(data['data']);
    }
    if (dataClassName == 'MenuArticleUpdate') {
      return deserialize<_i0z96yjp.MenuArticleUpdate>(data['data']);
    }
    if (dataClassName == 'MenuArticleView') {
      return deserialize<_in0m6e44.MenuArticleView>(data['data']);
    }
    if (dataClassName == 'MenuCategoryCreate') {
      return deserialize<_i3y2wlpl.MenuCategoryCreate>(data['data']);
    }
    if (dataClassName == 'MenuCategoryErrorCode') {
      return deserialize<_if8o71j1.MenuCategoryErrorCode>(data['data']);
    }
    if (dataClassName == 'MenuCategoryException') {
      return deserialize<_idwl0wi8.MenuCategoryException>(data['data']);
    }
    if (dataClassName == 'MenuCategoryPage') {
      return deserialize<_imphhgkl.MenuCategoryPage>(data['data']);
    }
    if (dataClassName == 'MenuCategoryUpdate') {
      return deserialize<_iu0xgttg.MenuCategoryUpdate>(data['data']);
    }
    if (dataClassName == 'MenuCategoryView') {
      return deserialize<_igs74mgr.MenuCategoryView>(data['data']);
    }
    if (dataClassName == 'UnitsType') {
      return deserialize<_ipcoxh71.UnitsType>(data['data']);
    }
    if (dataClassName == 'AppNotificationKind') {
      return deserialize<_i9dekkgn.AppNotificationKind>(data['data']);
    }
    if (dataClassName == 'AppNotificationPage') {
      return deserialize<_ija5hfle.AppNotificationPage>(data['data']);
    }
    if (dataClassName == 'AppNotificationView') {
      return deserialize<_i9qqazvn.AppNotificationView>(data['data']);
    }
    if (dataClassName == 'NotificationErrorCode') {
      return deserialize<_iyh8oqag.NotificationErrorCode>(data['data']);
    }
    if (dataClassName == 'NotificationException') {
      return deserialize<_ijg4tb97.NotificationException>(data['data']);
    }
    if (dataClassName == 'CustomerOrderAppend') {
      return deserialize<_iq3ckjf2.CustomerOrderAppend>(data['data']);
    }
    if (dataClassName == 'CustomerOrderItem') {
      return deserialize<_i8sd1sxe.CustomerOrderItem>(data['data']);
    }
    if (dataClassName == 'CustomerOrderLine') {
      return deserialize<_ibdj4rsl.CustomerOrderLine>(data['data']);
    }
    if (dataClassName == 'CustomerOrderLive') {
      return deserialize<_icbofyty.CustomerOrderLive>(data['data']);
    }
    if (dataClassName == 'CustomerOrderPage') {
      return deserialize<_i19z85bh.CustomerOrderPage>(data['data']);
    }
    if (dataClassName == 'CustomerOrderPlace') {
      return deserialize<_ilng8y1i.CustomerOrderPlace>(data['data']);
    }
    if (dataClassName == 'CustomerOrderSummary') {
      return deserialize<_ipj20c5x.CustomerOrderSummary>(data['data']);
    }
    if (dataClassName == 'CustomerOrderView') {
      return deserialize<_iw1gx7eb.CustomerOrderView>(data['data']);
    }
    if (dataClassName == 'OrderActorView') {
      return deserialize<_ic5jn53k.OrderActorView>(data['data']);
    }
    if (dataClassName == 'OrderAddItems') {
      return deserialize<_iqdnv1pi.OrderAddItems>(data['data']);
    }
    if (dataClassName == 'OrderBoardEvent') {
      return deserialize<_i0e52r5d.OrderBoardEvent>(data['data']);
    }
    if (dataClassName == 'OrderBoardEventKind') {
      return deserialize<_iavokc7u.OrderBoardEventKind>(data['data']);
    }
    if (dataClassName == 'OrderCancellationReason') {
      return deserialize<_iwctrinv.OrderCancellationReason>(data['data']);
    }
    if (dataClassName == 'OrderCreate') {
      return deserialize<_iwmhqcsn.OrderCreate>(data['data']);
    }
    if (dataClassName == 'OrderErrorCode') {
      return deserialize<_iepprhv5.OrderErrorCode>(data['data']);
    }
    if (dataClassName == 'OrderException') {
      return deserialize<_iumotmt8.OrderException>(data['data']);
    }
    if (dataClassName == 'OrderItemCreateLine') {
      return deserialize<_ihzk2s8h.OrderItemCreateLine>(data['data']);
    }
    if (dataClassName == 'OrderItemStatus') {
      return deserialize<_ihsl512g.OrderItemStatus>(data['data']);
    }
    if (dataClassName == 'OrderItemStatusUpdate') {
      return deserialize<_i8vmkag3.OrderItemStatusUpdate>(data['data']);
    }
    if (dataClassName == 'OrderItemView') {
      return deserialize<_in19xqkp.OrderItemView>(data['data']);
    }
    if (dataClassName == 'OrderPage') {
      return deserialize<_iyracxy5.OrderPage>(data['data']);
    }
    if (dataClassName == 'OrderStatus') {
      return deserialize<_iaqxrbm9.OrderStatus>(data['data']);
    }
    if (dataClassName == 'OrderView') {
      return deserialize<_i5x25q0s.OrderView>(data['data']);
    }
    if (dataClassName == 'BuildingPackAssignmentView') {
      return deserialize<_imgn43b3.BuildingPackAssignmentView>(data['data']);
    }
    if (dataClassName == 'BuildingPackEndReason') {
      return deserialize<_i48cxm1k.BuildingPackEndReason>(data['data']);
    }
    if (dataClassName == 'BuildingPackView') {
      return deserialize<_inombaek.BuildingPackView>(data['data']);
    }
    if (dataClassName == 'PackBillingPeriod') {
      return deserialize<_ilfxay8b.PackBillingPeriod>(data['data']);
    }
    if (dataClassName == 'PackCapabilities') {
      return deserialize<_it41yevh.PackCapabilities>(data['data']);
    }
    if (dataClassName == 'PackCreate') {
      return deserialize<_i8zaxiah.PackCreate>(data['data']);
    }
    if (dataClassName == 'PackErrorCode') {
      return deserialize<_iop7u0ua.PackErrorCode>(data['data']);
    }
    if (dataClassName == 'PackException') {
      return deserialize<_i2wkabnn.PackException>(data['data']);
    }
    if (dataClassName == 'PackFeature') {
      return deserialize<_iujtn9zd.PackFeature>(data['data']);
    }
    if (dataClassName == 'PackPage') {
      return deserialize<_i5b0y4d5.PackPage>(data['data']);
    }
    if (dataClassName == 'PackPublicView') {
      return deserialize<_iprelrqf.PackPublicView>(data['data']);
    }
    if (dataClassName == 'PackUpdate') {
      return deserialize<_icf9vjmf.PackUpdate>(data['data']);
    }
    if (dataClassName == 'PackView') {
      return deserialize<_ix8hsdo0.PackView>(data['data']);
    }
    if (dataClassName == 'CustomerReservationCreate') {
      return deserialize<_i8w5m1f8.CustomerReservationCreate>(data['data']);
    }
    if (dataClassName == 'ReservationCreate') {
      return deserialize<_iy7p1gx0.ReservationCreate>(data['data']);
    }
    if (dataClassName == 'ReservationCustomerMatch') {
      return deserialize<_i8125fsw.ReservationCustomerMatch>(data['data']);
    }
    if (dataClassName == 'ReservationErrorCode') {
      return deserialize<_ik5ecx68.ReservationErrorCode>(data['data']);
    }
    if (dataClassName == 'ReservationException') {
      return deserialize<_iog9n1vh.ReservationException>(data['data']);
    }
    if (dataClassName == 'ReservationView') {
      return deserialize<_ircxdpx7.ReservationView>(data['data']);
    }
    if (dataClassName == 'ReservationPhase') {
      return deserialize<_ij54j0d7.ReservationPhase>(data['data']);
    }
    if (dataClassName == 'ReservationStatus') {
      return deserialize<_igxvw6d4.ReservationStatus>(data['data']);
    }
    if (dataClassName == 'PlatformStats') {
      return deserialize<_igzxiay6.PlatformStats>(data['data']);
    }
    if (dataClassName == 'PublicPackUsage') {
      return deserialize<_icz9v6v9.PublicPackUsage>(data['data']);
    }
    if (dataClassName == 'TableFloorStatus') {
      return deserialize<_i64byz7d.TableFloorStatus>(data['data']);
    }
    if (dataClassName == 'TableListFilter') {
      return deserialize<_iuz62fg4.TableListFilter>(data['data']);
    }
    if (dataClassName == 'VenueTableCreate') {
      return deserialize<_iui9xd5q.VenueTableCreate>(data['data']);
    }
    if (dataClassName == 'VenueTableErrorCode') {
      return deserialize<_iqjhym86.VenueTableErrorCode>(data['data']);
    }
    if (dataClassName == 'VenueTableException') {
      return deserialize<_iu19bhmp.VenueTableException>(data['data']);
    }
    if (dataClassName == 'VenueTableUpdate') {
      return deserialize<_ie883ahu.VenueTableUpdate>(data['data']);
    }
    if (dataClassName == 'VenueTableView') {
      return deserialize<_ifz0lfor.VenueTableView>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('sip_sync', this);
    _iacc.Protocol().registerHostProtocol('sip_sync', this);
  }

  @override
  String getModuleName() => 'sip_sync';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
