/*********************************************
 * OPL 22.1.1.0 Model
 * Author: ADMIN
 * Creation Date: Jan 29, 2026 at 3:55:50 PM
 *********************************************/
 
//THỰC HIỆN LOẠI BỎ TẤT CẢ CÁC BIÊN xpr
int periods = ...;
int customer = ...;
int depots = ...;
int type_cap_CD =...;

range T = 1..periods;
range I = 1..customer;
range J = 1..depots;
range K = 1..type_cap_CD; // loại depot

float n[1..10] = ...; // này là để fake số cho chi phí lưu kho
//float r1= ...;
//float r2= ...;
//float p= ...;
float r= ...; // tỷ lệ thu hồi pin cũ
float a= ...; // Tỷ lệ chuyển đổi sản phẩm mới
float y= ...; // gamma: tỷ lệ chuyển đổi giữa pin và xe
float sigma= ...; //
float M= ...; // bigM

//// Cái này là biến quyết định chứ không phải là tham số
//float capCD= ...;
//float capED[J]= ...;
float cap_type_CD[J][K]= ...;
float cap_type_ED[J][K]= ...;
////

/// Sửa chỗ này
float f[J][K]= ...;
///
float c_ij[I][J]= ...;
float c_ES[J]= ...;
float cES[I]= ...;
float c_theta_ji[J][I]=...;
float c_theta_HPi[I]=...;
float c_theta_HPj[J]=...;
float c_theta_HPES=...;
float D[I][T]=...;

float int_capR_ES= ...; // Năng lực tái chế pin ban đầu
float int_capP_ES= ...; // Năng lực sản xuất pin ban đầu 

float capF= ...; //Năng lực tồn trữ xe của nhà máy tại HP
// Sẽ cân nhắc năng lực chứa này là vô hạn, tuy nhiên vẫn tốn chi phí lưu kho

// Bố m mới sửa
float int_capCF= ...; // Năng lực sản xuất ra xe ban đầu của nhà máy tại HP
float capCC[I]= ...; // Năng lực chứa xe tại i
float capEC[I]= ...; // Năng lực chứa pin tại i (đang cân nhắc vô hạn, tuy nhiên vẫn vẫn dính đến chi phí lưu trữ)
float capES= ...; // Năng lực chưa pin tại ES (đang cân nhắc vô hạn, tuy nhiên vẫn vẫn dính đến chi phí lưu trữ)

//
float ExP_ES[T]= ...; // Chi phí mở rộng năng lực sản xuất pin tại ES
float ExR_ES[T]= ...; // Chi phí mở rộng năng lực tái chế pin tại ES
float ExP_CF[T]= ...; // Chi phí mở rộng năng lực sản xuất xe tại HP
//
float Re= ...; // Chi phí tái sản xuất 1 pin
float ProdE= ...; // Chi phí sản xuất 1 pin mới
float ProdC= ...; // Chi phí sản xuất 1 xe mới (Hoặc là chi phí để thực hiện process cái pin vào trong trong một xe điện hoàn chỉnh tại nhà máy tại HP)
float Exp= ...; // Chi phí/ lợi nhuận đẩy pin hư hỏng ra đối tác tái chế bên ngoài
float Imp= ...; // Chi phí nhập khẩu pin mới
float IntCCpr[I]= ...; // Tồn kho ban đầu của xe (tức là của pin nhưng mà khi đã gắn được vào xe á) tại i
float IntECpr[I]= ...; // Tồn kho ban đầu của pin mới tại i
float IntQOE= ...; // Tồn kho ban đầu của pin hư hỏng, đã qua sử dụng tại ES
float IntES= ...;  // Tồn kho ban đầu của pin mới tại VinES
float IntCF= ...;  // Tồn kho ban đầu của xe tại HP
float IntEF= ...; // Tồn kho ban đầu của pin tại HP
float IntCD[J]= ...; // Tồn kho ban đầu của xe tại depot
float IntED[J]= ...; // Tồn kho ban đầu của pin cũ tại depot
float IntEDpr[J]= ...; // Tồn kho ban đầu của pin mới tại depot

// --- BIẾN QUYẾT ĐỊNH ---
dvar float+ X_ES[T]; // lượng pin cũ đướcử dụng xuất khẩu vào kỳ t
dvar float+ thetapr[J][I][T]; //Lượng xe đi từ j đến i
dvar float+ thetapr_HPi[I][T]; // Lượng xe  đi từ HP đến i
dvar float+ thetapr_HPj[J][T]; // Lượng xe  đi từ HP đến j
dvar float+ thetapr_ESHP[T]; // Lượng pin mới đi từ ES đến HP
dvar float+ omeP_ES[T]; // Lượng mở rộng công suất sản xuất tại VinES
dvar float+ omeR_ES[T]; // Lượng mở rộng công suất tái chế tại VinES
dvar float+ omeP_CF[T]; // Lượng mở rộng công suất sản xuất tại HP
dvar float+ Dis[T]; // Lượng pin cũ sẽ được đẩy đi ra bên ngoài
dvar float+ QBE[T]; // Lượng pin mới được được tạo ra từ tái chế, sản xuất mới, nhập khẩu tại VinES
dvar float+ QRE[T]; // Lượng pin mới được được tạo ra từ tái chế cũ tại VinES
dvar float+ QPE[T]; // Lượng pin mới được được tạo ra từ sản xuất tại VinES
dvar float+ IPE[T]; // Lượng pin mới được được tạo ra từ nhập khẩu tại VinES
dvar float+ IPF[T]; // Lượng pin mới được nhập khẩu tại HP 
dvar float+ QCF[T]; // Lượng xe được sản xuất tại HP

//dvar float+ xpr[J][I][T];
//dvar float+ xpr_ESj[J][T];
//dvar float+ xpr_ESi[I][T];
dvar float+ x[I][J][T]; // Lượng pin thu hồi đi từ i đến j
dvar float+ x_ES_i[I][T]; // lượng pin thu hồi đi i đến ES
dvar float+ xES[J][T]; // Lượng pin thu hồi đi từ j đến ES
dvar float+ IvtCCpr[I][T]; // lượng tồn kho xe tại i
//dvar float+ IvtECpr[I][T];
//dvar float+ QOE_Bef[T];
dvar float+ QOE_Aft[T]; // Lượng tồn kho pin cũ tại ES
dvar float+ IvtES[T]; // Lượng tồn kho pin mới tại ES
dvar float+ IvtEF[T]; // Lượng tồn kho pin mới tại nhà máy HP
dvar float+ IvtCF[T]; // Lượng tồn kho xe tại HP
dvar float+ Ivt_CD[J][T]; // Lượng tồn kho xe tại j
dvar float+ IvtED[J][T]; // Lượng tồn kho pin tại j
//dvar float+ IvtEDpr[J][T];

dvar boolean w[J]; // mở hay đóng j
dvar boolean Y[I][J]; // cấu hình thu hồi pin i - j
dvar boolean YES[I]; // cấu hình thu hồi pin i - ES
dvar boolean Y_j[J]; // cấu hình thu hồi pin j - ES
dvar boolean z[J][I]; // Cấu hình dòng xuôi j - i
dvar boolean zHP[I]; // cấu hình dòng xuôi HP - i
dvar boolean z_j[J]; // Cấu hình dòng xuôi HP - j
dvar boolean o[J][K]; // mở j loại k nào? 
////////////////////////////////////////////////////

//Biến cap sau khi thực hiện mở rộng hàng kỳ
dvar float+ capCF[T];
dvar float+ capR_ES[T];
dvar float+ capP_ES[T];

//// Biến trung gian về capa city của thằng Depot nếu như thằng l đó được chọn
//dvar float+ Choose_capCD[J];
//dvar float+ Choose_capED[J];

dvar float Z;
dvar float transport;
dvar float opening;
dvar float expanding;
dvar float producing;
dvar float frc;
dvar float inventorycost;

minimize Z;
subject to {
  Z == transport + opening + expanding + producing + frc + inventorycost;

// Mới chỉnh lại cái này  
  transport == sum(t in T, j in J, i in I)(c_ij[i][j]*x[i][j][t])
  		+ sum (t in T, i in I)(cES[i]*x_ES_i[i][t]) 
  		+ sum(t in T, j in J)(c_ES[j]*xES[j][t])
  		+ sum(i in I, j in J, t in T)(c_theta_ji[j][i]*thetapr[j][i][t])
  		+ sum(i in I, t in T) (c_theta_HPi[i]*thetapr_HPi[i][t])
  		+ sum(j in J, t in T) (c_theta_HPj[j]*thetapr_HPj[j][t])
  		+ sum (t in T) (c_theta_HPES*thetapr_ESHP[t]);
///////////////  
  opening == sum(j in J, k in K)(f[j][k]*o[j][k]);
  expanding == sum(t in T)(ExP_ES[t]*omeP_ES[t]+ExR_ES[t]*omeR_ES[t]+ExP_CF[t]*omeP_CF[t]);
  producing == sum(t in T)(Re*QRE[t]+ProdE*QPE[t]+ProdC*QCF[t]);
  frc == sum(t in T)(Exp*Dis[t]+Imp*(IPE[t]+IPF[t]));
  
  
  inventorycost == 
    sum(i in I, t in T) (n[1]*IvtCCpr[i][t]) +
    sum(t in T) (n[4]*QOE_Aft[t] + n[5]*IvtES[t] + n[6]*IvtEF[t] + n[7]*IvtCF[t]) +
    sum(j in J, t in T) (n[8]*Ivt_CD[j][t] + n[9]*IvtED[j][t]);

  // Constraints
  forall(i in I, t in T : t > 1) IvtCCpr[i][t-1] + thetapr_HPi[i][t] + sum(j in J) thetapr[j][i][t] == D[i][t] + IvtCCpr[i][t];
//  forall(i in I, t in T : t > 1) IvtECpr[i][t-1] + sum(j in J)xpr[j][i][t] + xpr_ESi[i][t] == D2[i][t] + IvtECpr[i][t];
  
  forall(i in I, t in T : t == 1) IntCCpr[i] + thetapr_HPi[i][t] + sum(j in J)thetapr[j][i][t] == D[i][t] + IvtCCpr[i][t];
//  forall(i in I, t in T : t == 1) IntECpr[i] + sum(j in J)xpr[j][i][t] + xpr_ESi[i][t] == D2[i][t] + IvtECpr[i][t];
  
  forall(i in I, t in T) IvtCCpr[i][t] <= capCC[i];
//  forall(i in I, t in T) IvtECpr[i][t] <= capEC[i];
  forall(i in I, t in T) sum(j in J)x[i][j][t] + x_ES_i[i][t] == r*D[i][t];
 
// MỚI THỰC HIỆN THÊM BIẾN LƯỢNG XUẤT KHẨU
//  forall(t in T : t > 1) QOE_Bef[t] + sum(j in J)xES[j][t] + sum(i in I)x_ES_i[i][t] == QOE_Aft[t-1] + X_ES[t] + Dis[t];
//  forall(t in T : t == 1) QOE_Bef[t] == IntQOE + X_ES[t];
  
  forall(t in T : t > 1) QOE_Aft[t-1] + sum(j in J)xES[j][t] + sum(i in I)x_ES_i[i][t] == QOE_Aft[t] + X_ES[t] + Dis[t];
  forall(t in T : t == 1) IntQOE + sum(j in J)xES[j][t] + sum(i in I)x_ES_i[i][t] == QOE_Aft[t] + X_ES[t] + Dis[t];
  forall(t in T) QBE[t] == QRE[t] + QPE[t] + IPE[t];
  forall(t in T) QPE[t] <= capP_ES[t];
  forall(t in T) QRE[t] <= capR_ES[t];
  forall(t in T) QRE[t] == sigma * X_ES[t];
  
  // THỰC HIỆN SỬA LẠI HỌ 3 RÀNG BUỘC Ở DƯỚI ĐÂY:
  forall(t in T : t > 1) IvtES[t-1] + QBE[t] - thetapr_ESHP[t] == IvtES[t];
  forall(t in T : t == 1) IntES + QBE[t] - thetapr_ESHP[t] == IvtES[t];
  forall(t in T) IvtES[t] + QOE_Aft[t] <= capES;
  
  forall(t in T : t > 1) IvtEF[t-1] + thetapr_ESHP[t] + IPF[t] - QCF[t]/y == IvtEF[t];
  forall(t in T : t == 1) IntEF + thetapr_ESHP[t] + IPF[t] - QCF[t]/y == IvtEF[t];
  
  //THÊM CÁI NÀY NỮA NÈ
  forall(t in T: t > 1) IvtCF[t-1] + QCF[t] - sum(j in J)thetapr_HPj[j][t] - sum(i in I)thetapr_HPi[i][t] == IvtCF[t];
  forall(t in T: t == 1) IntCF + QCF[t] - sum(j in J)thetapr_HPj[j][t] - sum(i in I)thetapr_HPi[i][t] == IvtCF[t];
  forall(t in T) IvtCF[t] <= capF; // Chỉ có duy nhất 1 cap
  forall(t in T) QCF[t] <= capCF[t];
  // THÊM CÁI NÀY
  forall(t in T : t > 1) QCF[t]/y <= IvtEF[t-1] + thetapr_ESHP[t];
  forall(t in T : t > 1) QCF[t]/y <= IntEF + thetapr_ESHP[t];
  
  forall(j in J, t in T : t > 1) Ivt_CD[j][t-1] + thetapr_HPj[j][t] - sum(i in I)thetapr[j][i][t] == Ivt_CD[j][t];
  forall(j in J, t in T : t == 1) IntCD[j] + thetapr_HPj[j][t] - sum(i in I)thetapr[j][i][t] == Ivt_CD[j][t];

////////////////////////////////////////////////////////////////////////////////// 
/// Sửa lại họ ràng buộc liên quan đến sức chứa tại Depot
//  forall(j in J, t in T) Ivt_CD[j][t] <= Choose_capCD[j];
//  forall(j in J) Choose_capCD[j] <= M*w[j];
//  forall(j in J) Choose_capCD[j] <= CapCD[j];
  forall(j in J, t in T) Ivt_CD[j][t] <= sum(k in K) (o[j][k]*cap_type_CD[j][k]);
//////////////////////////////////////////////////////////////////////////////////
  
  forall(j in J, t in T : t > 1) IvtED[j][t-1] - xES[j][t] + sum(i in I)x[i][j][t] <= IvtED[j][t];
  forall(j in J, t in T : t == 1) IntED[j] - xES[j][t] + sum(i in I)x[i][j][t] <= IvtED[j][t];
   
//  forall(j in J, t in T : t > 1) IvtEDpr[j][t-1] + xpr_ESj[j][t] - sum(i in I)xpr[j][i][t] <= IvtEDpr[j][t];
//  forall(j in J, t in T : t == 1) IntEDpr[j] + xpr_ESj[j][t] - sum(i in I)xpr[j][i][t] <= IvtEDpr[j][t];
  
//  forall(j in J, t in T) IvtED[j][t] + IvtEDpr[j][t] <= w[j]*capED[j];
//////////////////////////////////////////////////////////////////////////////////
/// Sửa lại họ ràng buộc liên quan đến sức chứa tại Depot
//  forall(j in J, t in T) IvtED[j][t] + IvtEDpr[j][t] <= Choose_capED[j];
//  forall(j in J) Choose_capED[j] <= M*w[j];
//  forall(j in J) Choose_capED[j] <= CapED[j];
  forall(j in J, t in T) IvtED[j][t] <= sum(k in K) (o[j][k]*cap_type_ED[j][k]);
//////////////////////////////////////////////////////////////////////////////////  
  
  forall(t in T : t > 1) capP_ES[t] == capP_ES[t-1] + omeP_ES[t];
  forall(t in T : t > 1) capR_ES[t] == capR_ES[t-1] + omeR_ES[t];
  forall(t in T : t > 1) capCF[t] == capCF[t-1] + omeP_CF[t];
  
  // Ràng buộc về mở rộng tại thời kỳ đầu tiên
  forall(t in T : t == 1) capP_ES[t] == int_capP_ES + omeP_ES[t];
  forall(t in T : t == 1) capR_ES[t] == int_capR_ES + omeR_ES[t];
  forall(t in T : t == 1) capCF[t] == int_capCF + omeP_CF[t];
  
  forall(i in I) sum(j in J)Y[i][j] + YES[i] <= 1;
  forall(i in I) sum(j in J)z[j][i] + zHP[i] <= 1;
//  Thêm mới thằng ràng buộc này về chỉ có tuyến được thực hiện khi depot được mở
  forall(i in I, j in J) Y[i][j] <= w[j];
  forall(i in I, j in J) z[j][i] <= w[j];
  
  
  forall(i in I, t in T, j in J) x[i][j][t] <= r*D[i][t]*Y[i][j];
  forall(i in I, t in T) x_ES_i[i][t] <= r*D[i][t]*YES[i];
  // Mới thêm
//  forall(i in I, t in T) xpr_ESi[i][t] <= M * YES[i]; 
//  forall(i in I, t in T, j in J) xpr[j][i][t] <= M * Y[i][j];
  forall(i in I, t in T, j in J) thetapr[j][i][t] <= M*z[j][i];
  forall(i in I, t in T) thetapr_HPi[i][t] <= M*zHP[i];
// Thêm ràng buộc liên quan đến định tuyến giữa j vvaf ES mà trước đó bị thiếu  
  forall(j in J) Y_j[j] <= w[j];
  forall(j in J) z_j[j] <= w[j];
  
  forall(j in J, t in T) xES[j][t] <= sum(i in I) r*D[i][t] * Y_j[j];
//  forall(j in J, t in T) xpr_ESj[j][t] <= M * Y_j[j];
  forall(j in J, t in T) thetapr_HPj[j][t] <= M * z_j[j];
  
  forall(j in J) sum(i in I) z[j][i] >= z_j[j]; //Ràng buộc để tránh định tuyến tùm lum khi không có dòng được thực hiện
  forall(j in J) sum(i in I) Y[i][j] >= Y_j[j]; //Ràng buộc để đảm bảo rằng nếu có tuyến đi đến j thì phải có tuyến trả hàng đi đến ES. 
  forall(i in I, j in J) z[j][i] <= z_j[j]; // Ràng buộc liên kết flow
  forall(i in I, j in J) Y[i][j] <= Y_j[j]; // Ràng buộc liên kết flow
////////////////////////

// Ràng buộc liên quan đến việc chọn lựa công suất tại Depot
  forall(j in J) sum(k in K )o[j][k] == w[j];
//  forall(j in J) sum(k in K ) (o[j][k]*cap_type_CD[j][k]) == CapCD[j];
//  forall(j in J) sum(k in K ) (o[j][k]*cap_type_ED[j][k]) == CapED[j];
  
}