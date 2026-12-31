#set text(lang: "zh", region: "cn")
#import "template.typ": *
#set text(font: (font-en, font-song))
#show strong: set text(font: (font-en, font-hei), weight: "regular")
#show emph: text.with(font: (font-en, font-kai), style: "normal")
#show: frame-style(styles.hint)
#show: ilm.with(
  title: [大学物理（荣誉）（2）],
  author: "Closure",
  figure-index: (enabled: true),
)
#set math.equation(numbering: none)

= 静电场
== 重要结论
#proposition[无限大均匀带电平面的电场][
  $ E = sigma / (2 epsilon_0) $
]
#proposition[无限长均匀带电线的电场][
  $ E = lambda / (2 pi epsilon_0 r) $
]
#proposition[均匀带电球面的电场][
  内部$E = 0$，外部相当于所有电荷集中在球心
]

#proposition[电偶极子][
  #definition[电偶极矩][$ arrow(p) = q arrow(l) $]
  $ arrow(E) = (p cos theta) / (2 pi epsilon_0 r^3) arrow(e)_r + (p sin theta) / (4 pi epsilon_0 r^3) arrow(e)_theta $
  $ V = (arrow(p) dot arrow(r))/(4 pi epsilon_0 r^3) $

  在均匀外电场中
  $ arrow(F) = 0 $
  $ arrow(M) = arrow(p) times arrow(E) $
  $ W = - arrow(p) dot arrow(E) $
]

== 库仑定律
#theorem[库仑定律][
  $ arrow(F) = (q_1 q_2) / (4 pi epsilon_0 r^2) arrow(e)_r $
]
== 电场强度 电势
#definition[电场强度][
  $ arrow(E) = arrow(F) / q $
]
#proposition[点电荷的电场强度][
  $ arrow(E) = q / (4 pi epsilon_0 r^2) arrow(e)_r $
  $ arrow(E) = integral_Q (d q) / (4 pi epsilon_0 r^2) arrow(e)_r $
]

#definition[电势][
  $ V = integral_P^(P_0) arrow(E) dot d arrow(l) = V_P - V_(P_0) $
]
#proposition[点电荷的电势][
  $ V = q / (4 pi epsilon_0 r) $
  $ V = integral_Q (d q) / (4 pi epsilon_0 r) $
]
#theorem[电势与电场强度的关系][
  $ arrow(E) = - nabla V $
  $ V_(a b) = integral_a^b arrow(E) dot d arrow(l) $
]

== 电场的基本规律
#theorem[高斯定理][
  $ integral.surf_S arrow(E) dot d arrow(S) = q / epsilon_0 $
  $ nabla dot arrow(E) = rho / epsilon_0 $
]

#theorem[环路定理][
  $ integral.cont_l arrow(E) dot d arrow(l) = 0 $
  $ nabla times arrow(E) = 0 $
]
== 导体
#proposition[静电平衡][
  + 导体内部场强处处为$0$
    $ arrow(E) = arrow(E)_0 + arrow(E)^' = 0 $
  + 导体内各处电势相同
  + 电荷只分布在导体表面上
]
#proposition[导体球壳][

  静电平衡时，导体球壳内表面电荷与空腔内电荷大小相等，符号相反
]
#theorem[导体表面电荷与表面外侧电场的关系][
  $ arrow(E) = sigma/epsilon_0 arrow(e)_n $
  #note[][$sigma$与曲率正相关]
]
== 电容与电容器
#definition[电容][
  $ C = Q / V $
]

#proposition[平板电容器][
  $ C = (epsilon_0 S) / d $

]

#proposition[球形电容器][
  $ C = 4 pi epsilon_0 (R_A R_B) / (R_B - R_A) $
]

#proposition[柱形电容器][
  $ C = (2 pi epsilon_0 l) / ln(R_2 / R_1) $
]

#proposition[串联][
  $ 1/C = 1/C_1 + 1/C_2 + 1/C_3 $
]

#proposition[并联][
  $ C = C_1 + C_2 + C_3 $
]
== 静电场的能量
#proposition[点电荷系的静电能][
  $ W = 1/2 sum_i q_i U_i $
  $ W = 1/2 integral_Q d q U $
]
#proposition[电容器的静电能][
  $ W_e = 1 / 2 U_C Q = 1/ 2 C U_C^2 = Q^2 / (2 C) $
]
#proposition[静电场的能量与能量密度][
  $ w_e = 1/2 arrow(E) dot arrow(D) = 1/2 epsilon E^2 $
  $ W_e = integral.triple_V w_e d V $
]

= 电介质
== 电介质的极化
#definition[极化][

  边缘出现极化电荷
  - 取向极化：有极分子介质
  - 位移极化：无极分子介质
]
== 极化强度和极化电荷
#definition[极化强度][

  $ arrow(P) = lim_(Delta V -> 0) (sum_i arrow(p)_i) / (Delta V) $
]
#proposition[极化电荷][
  $ q^' = - integral.surf_S arrow(P) dot d arrow(S) $
  $ sigma^' = arrow(P) dot arrow(e)_n $
  $ rho^' = - nabla dot arrow(P) $
]
== 介质中的电场
$ arrow(E) = arrow(E)_0 + arrow(E)^' $
#theorem[高斯定理][
  $ integral.surf_S arrow(E) dot d arrow(S) = (q_0 + q^') / epsilon_0 $
  $ nabla dot arrow(E) = (rho_0 + rho^') / epsilon_0 $
]

#theorem[环路定理][
  $ integral.cont_l arrow(E) dot d arrow(l) = 0 $
  $ nabla times arrow(E) = 0 $
]
== 电位移矢量
#definition[电位移矢量][
  $ arrow(D) = epsilon_0 arrow(E) + arrow(P) $
]
#theorem[高斯定理][
  $ integral.surf_S arrow(D) dot d arrow(S) = sum_i q_(0 i) $
  $ nabla dot arrow(D) = rho_0 $
]
#definition[介质电极化率][
  $ chi_e = epsilon_r - 1 $
]
#proposition[][
  $ arrow(D) = epsilon arrow(E) $
  $ arrow(P) = epsilon_0 (epsilon_r -1 ) arrow(E) = chi_e epsilon_0 arrow(E) $
]
#theorem[介质边界两侧电场的关系][

  - 电位移矢量法向分量连续
    $ D_(1 n) = D_(2 n), epsilon_1 E_(1 n) = epsilon_2 E_(2 n) $
  - 电场强度切向分量连续
    $ E_(1 t) = E_(2 t), D_(1 t)/epsilon_1 = D_(2 t)/epsilon_2 $

  $ epsilon_2 tan theta_1 = epsilon_1 tan theta_2 $
]
= 稳恒磁场

== 重要结论
#proposition[有限长直电流的磁场][
  $ B = (mu_0 I) / (4 pi d) (cos theta_1 - cos theta_2) $
]

#proposition[无限长直电流的磁场][
  $ B = (mu_0 I) / (2 pi d) $
]

#proposition[均匀柱面电流的磁场][
  内部$B = 0$，外部相当于所有电流集中在轴心
]

#proposition[圆电流轴线上的磁场][
  $ B = (mu_0 I R^2) / (2 (R^2 + z^2)^(3/2)) $
  $z>>R$
  $ B = (mu_0 arrow(m)) / (2 pi z^3) $
  #definition[磁矩][
    $ arrow(m) = N I S arrow(e)_n $
  ]
]

#proposition[螺线管的磁场][

  - 无限长螺线管（无论是否轴线上）
    $ B = mu_0 n I $
  - 半无限长螺线管（轴线上）
    $ B = 1/2 mu_0 n I $
]
#proposition[无限大平面电流的磁场][
  $ B = (mu_0 alpha) / 2 $
]
#proposition[两无限长平行直电流间的相互作用][
  $ d F_1 = (mu_0 I_1 I_2 d l_1) / (2 pi d) $
  $ d F_2 = (mu_0 I_1 I_2 d l_2) / (2 pi d) $
]
== 毕奥-萨伐尔定律
#theorem[毕奥-萨伐尔定律][
  $ d arrow(B) = mu_0 / (4 pi) (I d arrow(l) times arrow(e)_r) / r^2 $
]
#proposition[运动带电粒子的磁场][
  $ arrow(B) = mu_0 / (4 pi) (q arrow(v) times arrow(e)_r) / r^2 $
]

== 磁感应强度
#definition[磁感应强度][
  $ arrow(F) = q arrow(v) times arrow(B) $
]

== 磁场的基本规律
#proposition[磁高斯定理][
  $ integral.surf_S arrow(B) dot d arrow(S) = 0 $
  $ nabla dot arrow(B) = 0 $
]
#proposition[安培环路定理][
  $ integral.cont_l arrow(B) dot d arrow(l) = mu_0 I $
  $ nabla times arrow(B) = mu_0 arrow(J) $
]
*有关电流密度*
#proposition[][
  $ d I = n q v_d d S_perp $
  $ arrow(J) = n q arrow(v)_d $
]
#proposition[欧姆定律的微分形式][
  $ arrow(J) = sigma arrow(E) $
  #definition[电导率][
    $ sigma = 1 / rho $
  ]
]
== 磁场对载流导线的作用
#theorem[安培力][
  $ d arrow(F) = I d arrow(l) times arrow(B) $
]

#proposition[匀强磁场中载流导线受力与直电流相同][
  $ arrow(F) = integral_l (I d arrow(l) times arrow(B)) = I arrow(A B) times arrow(B) $
]

#proposition[磁压][
  $ p = 1/(2 mu_0) (B_1^2 - B_2^2) $
]

#proposition[载流线圈][
  均匀磁场中，刚性平面线圈

  $ arrow(F) = 0 $
  $ arrow(M) = arrow(m) times arrow(B) $
]

#theorem[安培力的功][稳恒磁场，稳恒电流
  $ A = I Delta Phi $
]
== 带电粒子的运动
#theorem[洛伦兹力][
  $ arrow(F) = q arrow(v) times arrow(B) $
]
#proposition[带电粒子在匀强磁场中的运动][
  $ R = (m v) / (q B) $
  $ T = (2 pi m) / (q B) $
]
#proposition[霍耳效应][
  $ U_H = R_H (B I) / b $
  #definition[霍尔系数][$ R_H = 1 / (n q) $]
]
= 磁介质
== 磁介质的磁化
#definition[磁化][

  表面出现磁化电流
  - 感应磁化：抗磁质
  - 取向磁化：顺磁质
]
== 磁化强度和磁化电流
#definition[磁化强度][
  $ arrow(M) = lim_(Delta V -> 0) (sum_i arrow(mu)_(m i)) / (Delta V) $
]
#proposition[磁化电流][
  $ I^' = integral.cont_l arrow(M) dot d arrow(l) $
  $ arrow(alpha)^' = arrow(M) times arrow(e)_n $
  $ arrow(J)^' = nabla times arrow(M) $
]
== 介质中的磁场
$ arrow(B) = arrow(B)_0 + arrow(B)^' $

#theorem[磁高斯定理][
  $ integral.surf_S arrow(B) dot d arrow(S) = 0 $
  $ nabla dot arrow(B) = 0 $
]

#theorem[安培环路定理][
  $ integral.cont_l arrow(B) dot d arrow(l) = mu_0 (I + I^') $
]
== 磁场强度
#definition[磁场强度][
  $ arrow(H) = arrow(B) / mu_0 - arrow(M) $
]

#theorem[安培环路定理][
  $ integral.cont_l arrow(H) dot d arrow(l) = I $
]

#definition[介质磁化率][
  $ chi_m = mu_r - 1 $
]

#proposition[][
  $ arrow(B) = mu arrow(H) $
  $ arrow(M) = (mu_r - 1) arrow(H) = chi_m arrow(H) $
]

#proposition[][
  - 顺磁质：$mu_r > 1, chi_m > 0$
  - 抗磁质：$mu_r < 1, chi_m < 0$
]

#theorem[介质边界两侧磁场的关系][

  - 磁感应强度法向分量连续
    $ B_(1 n) = B_(2 n), mu_1 H_(1 n) = mu_2 H_(2 n) $
  - 磁场强度切向分量连续
    $ H_(1 t) = H_(2 t), B_(1 t)/mu_1 = B_(2 t)/mu_2 $

  $ mu_2 tan theta_1 = mu_1 tan theta_2 $
]
= 电磁感应
== 法拉第电磁感应定律
#theorem[法拉第电磁感应定律][
  $ cal(E) = - (d Phi_m) / (d t) $
]

#proposition[通过电荷量][
  $ q = abs(Delta Phi)/R $
]
== 动生电动势
#theorem[动生电动势][
  $ cal(E) = integral_a^b (arrow(v) times arrow(B)) dot d arrow(l) $
]
== 感生电动势
#theorem[感应电场][
  $ integral.cont_l arrow(E)_i dot d arrow(l) = - integral.double_S (partial arrow(B)) / (partial t) dot d arrow(S) $
  $ nabla times arrow(E)_i = - (partial arrow(B)) / (partial t) $
]

#theorem[感生电动势][
  $ cal(E) = integral_a^b arrow(E)_i dot d arrow(l) $
]
== 自感和互感
#proposition[自感][
  $ Psi = L I $
  $ U = L (d I)/(d t) $
]

#proposition[串联][
  $ L = L_1 + L_2 + L_3 $
]

#proposition[并联][
  $ 1/L = 1/L_1 + 1/L_2 + 1/L_3 $
]

#proposition[互感][
  $ Psi_21 = M_21 I_1 $
  $ Psi_12 = M_12 I_2 $
  $ U_1 = L_1 (d I_1) / (d t) + M (d I_2) / (d t) $
  $ U_2 = M (d I_1) / (d t) + L_2 (d I_2) / (d t) $
]
#definition[耦合系数][
  $ k = M / (sqrt(L_1 L_2)) $
]

#proposition[顺接串联][
  $ L = L_1 + L_2 + 2 M $
]
#proposition[反接串联][
  $ L = L_1 + L_2 - 2 M $
]

== 磁场能量
#proposition[自感的能量][
  $ W_m = 1/2 I Psi = 1/2 L I^2 = Psi^2 / (2 L) $
]

#proposition[互感能量][
  $ W_m = 1/2 L_1 I_1^2 + 1/2 L_2 I_2^2 + M I_1 I_2 $
]

#proposition[磁场的能量与能量密度][
  $ w_m = 1/2 arrow(B) dot arrow(H) $
  $ W_m = integral.triple_V w_m d V $
]
== 麦克斯韦方程组
#definition[位移电流与位移电流密度][
  $ I_d = integral.double_S (partial arrow(D)) / (partial t) dot d arrow(S) $
  $ arrow(J)_d = (partial arrow(D)) / (partial t) $
]

#theorem[全电流定律][
  $ I_t = I_c + I_d + I_m $
  $ integral.surf_S arrow(J)_t dot d arrow(S) = 0 $
]

#theorem[麦克斯韦方程组][积分形式][
  $ integral.surf_S arrow(D) dot d arrow(S) = integral.triple_V rho d V $
  $ integral.cont_l arrow(E) dot d arrow(l) = - integral.double_S (partial arrow(B))/(partial t) dot d arrow(S) $
  $ integral.surf_S arrow(B) dot d arrow(S) = 0 $
  $
    integral.cont_l arrow(H) dot d arrow(l) = integral.double_S arrow(J) dot d arrow(S) + integral.double_S (partial arrow(D)) / (partial t) dot d arrow(S)
  $
]

#theorem[麦克斯韦方程组][微分形式][
  $ nabla dot arrow(D) = rho $
  $ nabla times arrow(E) = - (partial arrow(B)) / (partial t) $
  $ nabla dot arrow(B) = 0 $
  $ nabla times arrow(H) = arrow(J) + (partial arrow(D)) / (partial t) $
]

#theorem[][
  各向同性线性介质
  $ arrow(D) = epsilon arrow(E) $
  $ arrow(B) = mu arrow(H) $
  $ arrow(J) = sigma arrow(E) $
]

== 电磁波的辐射和传播
#theorem[波动方程][
  $ (partial^2 arrow(E)) / (partial t^2) = v^2 nabla^2 arrow(E) $
  $ (partial^2 arrow(H)) / (partial t^2) = v^2 nabla^2 arrow(H) $
  $ v = 1/ sqrt(epsilon mu) $
]
#theorem[电磁波][
  $ arrow(E) = arrow(E)_0 cos(omega t - arrow(k) dot arrow(r)) $
  $ arrow(H) = arrow(H)_0 cos(omega t - arrow(k) dot arrow(r)) $
]
#proposition[电磁波的性质][
  + $arrow(E), arrow(B), arrow(k)$两两垂直，$arrow(k) parallel arrow(E) times arrow(B)$
  + $arrow(E), arrow(B)$同相位
  + $abs(arrow(E)) / abs(arrow(B)) = v, sqrt(epsilon) abs(arrow(E)) = sqrt(mu) abs(arrow(H))$
]

#proposition[能量密度][
  $ w = 1/2 (arrow(E) dot arrow(D) + arrow(B) dot arrow(H)) = 1/2(epsilon E^2 + mu H^2) $
]

#proposition[能流密度 坡因廷矢量][
  $ S = w v $
  $ arrow(S) = arrow(E) times arrow(H) $
]

#proposition[强度][
  $ I = overline(S) = 1/2 E_0 H_0 = 1/2 sqrt(epsilon / mu) E_0^2 $
]

= 光的干涉
== 光波的相干叠加
#proposition[相干叠加][
  $ I = I_1 + I_2 + 2 sqrt(I_1 I_2) cos Delta phi $
]
#proposition[非相干叠加][
  $ I = I_1 + I_2 $
]

== 双缝干涉
#proposition[双缝干涉][
  $ delta = d x / L $
  $ Delta x = L/d lambda $
  $ I = 4 I_0 cos^2 (pi/lambda d sin theta) $
]
#definition[对比度][
  $ V = (I_max - I_min) / (I_max + I_min) $
]
#definition[光程][
  $ n x $
  $ Delta phi = (2 pi)/lambda n x $
  $ Delta t = (n x)/c $
]
#theorem[费马原理][

  光从空间一点到另一点是沿着时间/光程为极值的路径传播的
]
#definition[空间相干性][

  光源宽度为$b$，能产生干涉条纹的$b$的最大值的情形为边缘线光源的第$1$级暗纹与中部线光源的中央明纹重合。产生干涉条纹的条件为

  $ b<(l lambda)/d $

  #definition[相干间隔][
    $ d_0 = l/b lambda $
  ]
  相干间隔越大，空间相干性越好
]
#definition[时间相干性][

  $Delta x$：光波列真空中长度

  $lambda$：中心波长

  $Delta lambda$：谱线宽度

  $ Delta x = lambda^2 / (Delta lambda) $

  #definition[相干长度][
    $ delta_m = Delta x $
  ]
  #definition[相干时间][
    $ tau = delta_m / c $
  ]
  相干长度，相干时间越大，时间相干性越好
]
== 薄膜的等倾干涉
#proposition[等倾干涉][
  $ delta = 2 e n_2 cos gamma (+ lambda / 2) = 2 e sqrt(n_2^2 - n_1^2 sin^2 i) (+lambda/2) $
  $ abs(Delta gamma) = lambda / (2 n_2 e sin gamma) $
  内环级次高，内疏外密
]
#note[][光从光疏介质射向光密介质，反射光有半波损失]
== 薄膜的等厚干涉
#proposition[等厚干涉][
  $ delta = 2 n_2 e (+ lambda / 2) $
  #proposition[劈尖干涉][
    $ Delta e = lambda / (2 n_2) $
    $ Delta x = lambda / (2 n_2 theta) $
  ]
  #proposition[牛顿环][
    $ e = r^2 / (2 R) $
    $ Delta r = sqrt((R lambda)/n)(sqrt(K+1) - sqrt(K)) $
    外环级次高，内疏外密
  ]
]
== 迈克尔逊干涉仪
#proposition[用迈克尔逊干涉仪测量波长差][

  - 清晰$->$模糊
    $ 2 Delta t cos theta_i = Delta k lambda_1 = (Delta k - 1/2) lambda_2 $
    $ Delta k = overline(lambda) / (2 Delta lambda) $
  - 清晰$->$模糊$->$清晰
    $ 2 Delta t' cos theta_i = Delta k' lambda_1 = (Delta k' - 1) lambda_2 $
    $ Delta k' = overline(lambda) / (Delta lambda) $
]
= 光的衍射
== 夫琅禾费单缝衍射
#proposition[单缝衍射][
  $ beta = pi/lambda a sin theta $
  $ I = I_0 ((sin beta)/beta)^2 $
  - 暗纹
    $ a sin theta = plus.minus k lambda, k = 1, 2, dots $
    $ x = f tan theta = plus.minus k (f lambda)/a $
  - 次级明纹
    $ tan beta = beta $
  - 条纹宽度
    - 中央明纹
      $ Delta x_0 = 2 (f lambda)/a $
    - 次级明纹
      $ Delta x = (f lambda)/a $
]
#proposition[双缝干涉&单缝衍射][
  $ I = 4 I_0 ((sin beta)/beta)^2 cos^2(pi / lambda d sin theta) $
  - 明纹
    $ d sin theta = plus.minus k lambda, k = 0, 1, dots $
  - 暗纹
    $ d sin theta = plus.minus k'/2 lambda, k' != 2 k $
    $ a sin theta = plus.minus n lambda, n = 1, 2, dots $
  - 缺级
    $ k = plus.minus d/a n, n = 1, 2, dots $
]
== 光栅衍射
#proposition[多缝干涉][
  $ alpha = pi/lambda d sin theta $
  $ I = I_0 ((sin N alpha)/(sin alpha))^2 $
  - 主极大
    $ d sin theta = plus.minus k lambda, k = 0, 1, dots $
  - 暗纹
    $ d sin theta = plus.minus k'/N lambda, k' != k N $
]
#proposition[光栅衍射][
  $ I = I_0 ((sin beta)/beta)^2 ((sin N alpha)/(sin alpha))^2 $
  - 主极大
    $ d sin theta = plus.minus k lambda, k = 0, 1, dots $
  - 暗纹
    $ d sin theta = plus.minus k'/N lambda, k' != k N $
    $ a sin theta = plus.minus n lambda, n = 1, 2, dots $
  - 缺级
    $ k = plus.minus d/a n, n = 1, 2, dots $
]
#proposition[斜入射光栅方程][
  $ d (sin theta + sin i) = plus.minus k lambda, k = 0, 1, dots $
  $i$与$theta$在法线同侧时同号
]

== 光学仪器的分辨本领
#proposition[夫琅禾费圆孔衍射][

  圆孔孔径为$D$，第一级暗环对应的衍射角为$theta_1$，$theta_1$也是爱里斑半径对透镜光心所张角度
  $ D sin theta_1 = 1.22 lambda $
]
#definition[光学仪器的分辨本领][
  #definition[恰能分辨][
    一个像斑的中心恰好落在另一像斑的边缘
  ]
  #definition[最小分辨角][
    $ delta theta = theta_1 = 1.22 lambda/D $
  ]
  #definition[分辨本领
  ][
    $ R = 1/ (delta theta) = D / (1.22 lambda) $
  ]
]
#definition[谱线的半角宽度][主极大到最邻近暗纹的角宽度

  光栅光谱的第$k$级主极大半角宽度
  $ Delta theta_"hw" = lambda / (N d cos theta_k) $
]
#definition[光栅的分辨本领][
  #definition[恰能分辨][$lambda+Delta lambda$的$k$级主极大与$lambda$的最近邻极小相重合
    $ k Delta lambda = lambda / N $
  ]
  #definition[色分辨本领][$ R = lambda / (Delta lambda) = k N, k != 0 $]
  #definition[角色散本领][$ D = (d theta)/(d lambda) = k/(d cos theta) $]
]
== X 射线衍射
#proposition[布喇格公式][

  散射光干涉加强条件：
  $ 2 d sin Phi = k lambda, k = 1, 2, dots $
]
= 光的偏振
== 偏振光和自然光
#definition[线偏振光][$2$个相互垂直，同频率，同相位（或相位差为$pi$）的线偏振光]
#definition[圆偏振光 椭圆偏振光][$2$个相互垂直，同频率，相位差确定的线偏振光]
#definition[自然光][$2$个相互垂直，等幅，不相干的线偏振光]
#definition[部分偏振光][自然光和线偏振光]
#definition[偏振度][
  $ P = (I_max - I_min) / (I_max + I_min) $
]
== 马吕斯定律
#theorem[马吕斯定律][
  $ I = I_0 cos^2 alpha $
  自然光入射，
  $ I = I_0/2 $
]
== 反射光和折射光的偏振
#theorem[布儒斯特定律][

  大部分反射光偏振方向垂直于入射面，大部分折射光偏振方向平行于入射面

  当入射角等于布儒斯特角$i_b$时，反射光成为线偏振光

  $ i_b + gamma = pi/2 $
  $ tan i_b = n_2 / n_1 $
]
== 光的双折射
#definition[主平面][光的传播方向与光轴构成的平面
]
#definition[主截面][光轴和法线构成的平面]
#proposition[][
  $o$光和$e$光振动方向相互垂直
  - $o$光光矢量垂直于$o$光主平面，垂直于光轴
  - $e$光光矢量平行于$e$光主平面
]
#proposition[][
  - $o$光波阵面为球面，任意方向为$v_o$
  - $e$光波阵面为旋转椭球面，光轴方向为$v_o$，垂直于光轴方向为$v_e$
]
#definition[正晶体 负晶体][
  - 正晶体：$v_e < v_o, n_e > n_o$，椭球在球内（瘦）
  - 负晶体：$v_e > v_o, n_e < n_o$，椭球在球外（胖）
]
== 偏振棱镜
#proposition[尼科耳棱镜][
  偏振化方向与主截面平行
]
== 波片
#proposition[波片][
  $ delta = abs(n_o - n_e) d $
  $ Delta phi = phi_e - phi_o = (2 pi)/lambda (n_o d - n_e d) $
]
#proposition[四分之一波片][
  $ delta = lambda/4, abs(Delta phi) = pi/2 $
  从线偏振光获得正椭圆偏振光（或相反）
]
#proposition[二分之一波片][
  $ delta = lambda/2, abs(Delta phi) = pi $
  使线偏振光振动面转过$2 alpha$，使圆偏振光转动方向反向
]
#proposition[全波片][
  $ delta = lambda, abs(Delta phi) = 2 pi $
  不改变偏振状态，只增加光程差
]

== 偏振光的检验
#strategy[自然光 部分偏振光 线偏振光][

  通过偏振片，旋转偏振片
  - $I$不变，自然光
  - $I$变，有消光，线偏振光
  - $I$变，无消光，部分偏振光

  以$i_b$入射到界面上，保持$i = i_b$不变，以入射线为轴旋转界面，观察反射光
  - $I$不变，自然光
  - $I$变，有消光，线偏振光
  - $I$变，无消光，部分偏振光
]

#strategy[自然光 部分偏振光 正椭圆偏振光][

  通过$lambda/4$波片与偏振片，旋转偏振片
  - $I$不变，自然光
  - $I$变，有消光，正椭圆偏振光
  - $I$变，无消光，部分偏振光
]

= 量子力学基础
== 黑体辐射与普朗克的能量子假设
#definition[单色辐出度][
  $ M_lambda (T) = (d E_lambda)/(d lambda) $
]
#definition[辐出度][
  $ M(T) = integral_0^(infinity) M_lambda (T) d lambda $
]
#definition[吸收比][
  $ alpha(T) = E^"吸收"/E^"入射" $
]
#definition[单色吸收比][
  $ alpha(lambda, T) = E^"吸收"_lambda/E^"入射"_lambda $
]
#definition[反射比][
  $ r(T) = E^"反射"/E^"入射" $
]

#definition[单色反射比][
  $ r(lambda, T) = E^"反射"_lambda/E^"入射"_lambda $
]

#proposition[][

  不透明物体，
  $ alpha(T) + r(T) = 1 $
  $ alpha(lambda, T) + r(lambda, T) = 1 $
]

#theorem[基尔霍夫定律][
  $ (M_1(lambda,T))/(alpha_1(lambda, T)) = (M_2(lambda,T))/(alpha_2(lambda, T)) = dots = M_0(lambda, T) $
]
#theorem[斯特藩-玻尔兹曼定律][
  $ M(T) = sigma T^4 $
]
#theorem[维恩位移定律][
  $ T lambda_m = b $
]

== 光电效应和爱因斯坦的光子理论
#theorem[光电效应方程][
  $ e U_c = 1/2 m v^2 = h nu - A = h nu - h nu_0 $
]
== 玻尔的氢原子理论
#definition[波数][
  $ tilde(nu) = 1/lambda = nu / c $
]
#proposition[里德伯公式][
  $ tilde(nu) = R_H (1/m^2 - 1/n^2) = (m e^4)/(8 epsilon_0^2 h^3 c)(1/m^2 - 1/n^2) $
]

#theorem[玻尔假设][
  + 定态条件
  + 频率条件 $ h nu = E_n - E_m $
  + 角动量量子化条件 $ m v r = n planck $
]

#proposition[氢原子][
  $ r_n = (n^2 epsilon_0 h^2)/(pi m e^2) = n^2 r_1 $
  $ E_n = - (m e^4)/(8 epsilon_0^2 h^2 n^2) = E_1 / n^2 $
  $E_1 = -13.6 "eV"$
]

== 微观粒子的波动性
#theorem[德布罗意假设][
  $ E = h nu = planck omega $
  $ arrow(p) = h/lambda arrow(n) = planck k arrow(n) $
]
#theorem[物质波][
  $ Psi(arrow(r), t) = A e^(i/planck (arrow(p) dot arrow(r) - E t)) $
]

== 波函数及其统计解释
#proposition[概率密度][
  $ rho(arrow(r), t) = abs(Psi(arrow(r), t))^2 = Psi(arrow(r), t)^* Psi(arrow(r), t) $
]
#theorem[量子态的叠加原理][
  $ Psi(arrow(r), t) = c_1 Psi_1 (arrow(r), t) + c_2 Psi_2 (arrow(r), t) $
]
== 不确定关系
#theorem[位置与动量的不确定关系][
  $ Delta x Delta p_x >= planck/2 $
]
#theorem[能量与时间的不确定关系][
  $ Delta E Delta t >= planck/2 $
]
== 薛定谔方程
#proposition[平均值][
  $ chevron(Q) = integral_(-infinity)^(+infinity) Psi^* (x, t) [hat(Q) Psi(x, t)] d x $
]
#proposition[常用算符][
  $ hat(arrow(p)) = - i planck nabla $
  $ hat(arrow(r)) = arrow(r) $
  $ hat(T) = - planck^2 / (2 m) nabla^2 $
  $ hat(F) (arrow(r), arrow(p)) = F(hat(arrow(r)), hat(arrow(p))) $
]
#definition[哈密顿算符][
  $ hat(H) = -planck^2/(2 m) nabla^2 + U(arrow(r), t) $
]
#theorem[薛定谔方程][
  $ i planck partial/(partial t) Psi(arrow(r), t) = hat(H) Psi(arrow(r), t) $
]
#theorem[定态薛定谔方程][
  $ hat(H) psi(arrow(r)) = E psi(arrow(r)) $
]
#proposition[定态波函数][
  $ Psi(arrow(r), t) = psi(arrow(r)) e^(-i/planck E t) $
]
== 一维定态问题
#proposition[一维薛定谔方程的定解问题][
  $ Psi(x, t) = sum_(n=1)^infinity c_n e^(-(i E_n t)/planck) psi_n (x) $
  $ phi(x) = Psi(x, t=0) = sum_(n=1)^infinity c_n psi_n (x) $
  若${psi_n (x)}$为正交归一函数集，
  $ c_l = integral phi(x) psi_l^* (x) d x $
]
#proposition[量子力学关于测量的基本假设][
  $ chevron(Q) = sum_n abs(c_n)^2 q_n $
  测量时坍缩到一个本征态上，测量值为本征值，坍缩概率为$abs(c_n)^2$
]

#proposition[一维无限深方势阱][
  $ U(x) = cases(0 quad& 0<=x<=a, infinity quad& x<0"或"x>a) $
  $ E_n = (n^2 planck^2 pi^2)/(2 m a^2) $
  $ psi_n (x) = cases(sqrt(2/a) sin ((n pi x)/a) quad& 0<=x<=a, 0 quad& x<0"或"x>a) $
]
#proposition[一维谐振子][
  $ U(x) = 1/2 k x^2 = 1/2 m omega^2 x^2 $
  $ E_n = (n+1/2) planck omega = (n+1/2) h nu $
]

== 角动量和氢原子
#proposition[角动量][
  $ arrow(L) = arrow(r) times hat(arrow(p)) = - i planck (arrow(r) times nabla) $
  $ L_x = y hat(p_z) - z hat(p_y) $
  $ L_y = z hat(p_x) - x hat(p_z) $
  $ L_z = x hat(p_y) - y hat(p_x) $
  $ L^2 = L_x^2 + L_y^2 + L_z^2 $
]
#proposition[氢原子][

  $ psi_(n l m_l)(r, theta, phi) = R_(n l)(r) Y_(l m_l)(theta, phi) $
  主量子数：$n = 1, 2, 3, dots$

  角量子数：$l = 0, 1, dots, n - 1$

  磁量子数：$m_l = -l, -l + 1, dots, 0, dots, l - 1, l$
  $ E_n = - m_e/(2 planck^2 n^2) (e^2/(4 pi epsilon_0))^2 approx -13.6/n^2 "eV" $
  $ L = sqrt(l(l + 1)) planck $
  $ L_z = m_l planck $
]
#proposition[电子的自旋][

  自旋量子数：$s = 1/2$

  自旋磁量子数：$m_s = plus.minus 1/2$
  $ S = sqrt(s(s + 1)) planck = sqrt(3)/2 planck $
  $ S_z = m_s planck = plus.minus 1/2 planck $
]
#proposition[多电子原子][

  同一主壳层可能容纳的最多电子数
  $ N_n = sum_(l=0)^(n-1) 2 (2 l + 1) = 2 n^2 $
]
