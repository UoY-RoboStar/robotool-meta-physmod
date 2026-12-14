 section \<open> Proof_solution Physics Equations \<close> 
theory Acrobot_Controllability
  imports
    "Hybrid-Verification.Hybrid_Verification"
    "HOL-Decision_Procs.Commutative_Ring"
begin

consts Phi :: "nat \<Rightarrow> nat \<Rightarrow> (real mat[4, 4]) list \<Rightarrow> real mat[3, 3]"

dataspace proof_solution_system = 
  variables
    N :: real
    B_k :: "(real mat[4, 4]) list"
    X_J :: "(real mat[6, 6]) list"
    X_T :: "(real mat[6, 6]) list"
    V :: "real ^18"
    f :: "real ^18"
    a :: "real ^18"
    b :: "real ^18"
    alpha :: "real ^18"
    phi :: "real mat[18, 18]"
    M :: "real mat[18, 18]"
    theta :: "real ^2"
    tau :: "real ^2"
    C :: "real ^2"
    H :: "real mat[2, 18]"
    M_mass :: "real mat[2, 2]"
    H_1 :: "real mat[1, 6]"
    H_2 :: "real mat[1, 6]"
    damping :: "real mat[2, 2]"
    tau_d :: "real ^2"
    damping_1 :: real
    damping_2 :: real
    B_1 :: "real mat[4, 4]"
    X_T_1 :: "real mat[6, 6]"
    M_1 :: "real mat[6, 6]"
    r_v1 :: real
    T_2_1 :: "real mat[4, 4]"
    B_2 :: "real mat[4, 4]"
    X_T_2 :: "real mat[6, 6]"
    M_2 :: "real mat[6, 6]"
    r_v2 :: real
    T_3_2 :: "real mat[4, 4]"
    B_3 :: "real mat[4, 4]"
    X_T_3 :: "real mat[6, 6]"
    M_3 :: "real mat[6, 6]"
    X_J_1 :: "real mat[6, 6]"
    X_J_2 :: "real mat[6, 6]"
    B_ctrl :: "real mat[2, 1]"
    u :: "real ^1"
    theta' :: "real ^2"
    theta'' :: "real ^2"
    M_mass_inv :: "real mat[2, 2]"


context proof_solution_system
begin

(* === BEGIN auto-generated from Acrobot_SKO_controlled.pm via T3/T4/T5 pipeline === *)

definition n_init where "n_init \<equiv> (N = 2)\<^sup>e"
definition b_k_init where "b_k_init \<equiv> (B_k = [B_1, B_2, B_3])\<^sup>e"
definition x_j_init where "x_j_init \<equiv> (X_J = [X_J_1, X_J_2])\<^sup>e"
definition x_t_init where "x_t_init \<equiv> (X_T = [X_T_1, X_T_2, X_T_3])\<^sup>e"
definition m_init where "m_init \<equiv> (M = \<^bold>[[1.33,0.0,0.0,0.0,1.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0], [0.0,1.0,0.0,-1.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0], [0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0], [0.0,-1.0,0.0,1.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0], [1.0,0.0,0.0,0.0,1.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0], [0.0,0.0,0.0,0.0,0.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0], [0,0,0,0,0,0,0.333,0.0,0.0,0.0,0.5,0.0,0,0,0,0,0,0], [0,0,0,0,0,0,0.0,0.25,0.0,-0.5,0.0,0.0,0,0,0,0,0,0], [0,0,0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0], [0,0,0,0,0,0,0.0,-0.5,0.0,1.0,0.0,0.0,0,0,0,0,0,0], [0,0,0,0,0,0,0.5,0.0,0.0,0.0,1.0,0.0,0,0,0,0,0,0], [0,0,0,0,0,0,0.0,0.0,0.0,0.0,0.0,1.0,0,0,0,0,0,0], [0,0,0,0,0,0,0,0,0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0], [0,0,0,0,0,0,0,0,0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0], [0,0,0,0,0,0,0,0,0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0], [0,0,0,0,0,0,0,0,0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0], [0,0,0,0,0,0,0,0,0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0], [0,0,0,0,0,0,0,0,0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0]\<^bold>])\<^sup>e"
definition h_init where "h_init \<equiv> (H = \<^bold>[[1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0], [0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0]\<^bold>])\<^sup>e"
definition b_1_init where "b_1_init \<equiv> (B_1 = \<^bold>[[1.0,0.0,0.0,0.0], [0.0,1.0,0.0,0.15], [0.0,0.0,1.0,0.0], [0,0,0,1]\<^bold>])\<^sup>e"
definition x_t_1_init where "x_t_1_init \<equiv> (X_T_1 = \<^bold>[[1,0,0,0,0,0], [0,1,0,0,0,0], [0,0,1,0,0,0], [0,-1.0,0,1,0,0], [1.0,0,0,0,1,0], [0,0,0,0,0,1]\<^bold>])\<^sup>e"
definition b_2_init where "b_2_init \<equiv> (B_2 = \<^bold>[[1.0,0.0,0.0,0.0], [0.0,1.0,0.0,0.0], [0.0,0.0,1.0,0.0], [0,0,0,1]\<^bold>])\<^sup>e"
definition x_t_2_init where "x_t_2_init \<equiv> (X_T_2 = \<^bold>[[1,0,0,0,0,0], [0,1,0,0,0,0], [0,0,1,0,0,0], [0,0,0,1,0,0], [0,0,0,0,1,0], [0,0,0,0,0,1]\<^bold>])\<^sup>e"
definition b_3_init where "b_3_init \<equiv> (B_3 = \<^bold>[[1.0,0.0,0.0,0.0], [0.0,1.0,0.0,0.0], [0.0,0.0,1.0,0.0], [0,0,0,1]\<^bold>])\<^sup>e"
definition x_t_3_init where "x_t_3_init \<equiv> (X_T_3 = \<^bold>[[1,0,0,0,0,0], [0,1,0,0,0,0], [0,0,1,0,0,0], [0,0,0,1,0,0], [0,0,0,0,1,0], [0,0,0,0,0,1]\<^bold>])\<^sup>e"
definition b_ctrl_init where "b_ctrl_init \<equiv> (B_ctrl = \<^bold>[[1.0], [0.0]\<^bold>])\<^sup>e"
definition damping_init where "damping_init \<equiv> (damping = \<^bold>[[0.1,0.0], [0.0,0.1]\<^bold>])\<^sup>e"


definition submatrix_phi_0_0_3_3_eq where "submatrix_phi_0_0_3_3_eq \<equiv> (\<^bold>[[phi$0$0,phi$0$1,phi$0$2],
  [phi$1$0,phi$1$1,phi$1$2],
  [phi$2$0,phi$2$1,phi$2$2]\<^bold>] = \<^bold>[[1,0,0],
  [0,1,0],
  [0,0,1]\<^bold>])\<^sup>e"
definition submatrix_phi_0_3_3_3_eq where "submatrix_phi_0_3_3_3_eq \<equiv> (\<^bold>[[phi$0$3,phi$0$4,phi$0$5],
  [phi$1$3,phi$1$4,phi$1$5],
  [phi$2$3,phi$2$4,phi$2$5]\<^bold>] = \<^bold>[[0,0,0],
  [0,0,0],
  [0,0,0]\<^bold>])\<^sup>e"
definition submatrix_phi_0_6_3_3_eq where "submatrix_phi_0_6_3_3_eq \<equiv> (\<^bold>[[phi$0$6,phi$0$7,phi$0$8],
  [phi$1$6,phi$1$7,phi$1$8],
  [phi$2$6,phi$2$7,phi$2$8]\<^bold>] = \<^bold>[[0,0,0],
  [0,0,0],
  [0,0,0]\<^bold>])\<^sup>e"
definition submatrix_phi_3_3_3_3_eq where "submatrix_phi_3_3_3_3_eq \<equiv> (\<^bold>[[phi$3$3,phi$3$4,phi$3$5],
  [phi$4$3,phi$4$4,phi$4$5],
  [phi$5$3,phi$5$4,phi$5$5]\<^bold>] = \<^bold>[[1,0,0],
  [0,1,0],
  [0,0,1]\<^bold>])\<^sup>e"
definition submatrix_phi_3_6_3_3_eq where "submatrix_phi_3_6_3_3_eq \<equiv> (\<^bold>[[phi$3$6,phi$3$7,phi$3$8],
  [phi$4$6,phi$4$7,phi$4$8],
  [phi$5$6,phi$5$7,phi$5$8]\<^bold>] = \<^bold>[[0,0,0],
  [0,0,0],
  [0,0,0]\<^bold>])\<^sup>e"
definition submatrix_phi_3_0_3_3_eq where "submatrix_phi_3_0_3_3_eq \<equiv> (\<^bold>[[phi$3$0,phi$3$1,phi$3$2],
  [phi$4$0,phi$4$1,phi$4$2],
  [phi$5$0,phi$5$1,phi$5$2]\<^bold>] = Phi 2 1 B_k)\<^sup>e"
definition submatrix_phi_6_6_3_3_eq where "submatrix_phi_6_6_3_3_eq \<equiv> (\<^bold>[[phi$6$6,phi$6$7,phi$6$8],
  [phi$7$6,phi$7$7,phi$7$8],
  [phi$8$6,phi$8$7,phi$8$8]\<^bold>] = \<^bold>[[1,0,0],
  [0,1,0],
  [0,0,1]\<^bold>])\<^sup>e"
definition submatrix_phi_6_0_3_3_eq where "submatrix_phi_6_0_3_3_eq \<equiv> (\<^bold>[[phi$6$0,phi$6$1,phi$6$2],
  [phi$7$0,phi$7$1,phi$7$2],
  [phi$8$0,phi$8$1,phi$8$2]\<^bold>] = Phi 3 1 B_k)\<^sup>e"
definition submatrix_phi_6_3_3_3_eq where "submatrix_phi_6_3_3_3_eq \<equiv> (\<^bold>[[phi$6$3,phi$6$4,phi$6$5],
  [phi$7$3,phi$7$4,phi$7$5],
  [phi$8$3,phi$8$4,phi$8$5]\<^bold>] = Phi 3 2 B_k)\<^sup>e"

definition b_k_eq where "b_k_eq \<equiv> (B_k = [B_1, B_2, B_3])\<^sup>e"
definition x_t_eq where "x_t_eq \<equiv> (X_T = [X_T_1, X_T_2, X_T_3])\<^sup>e"
definition x_j_eq where "x_j_eq \<equiv> (X_J = [X_J_1, X_J_2])\<^sup>e"
definition v_eq where "v_eq \<equiv> (V = transpose phi ** transpose H *v theta')\<^sup>e"
definition alpha_eq where "alpha_eq \<equiv> (alpha = transpose phi ** transpose H *v theta' + a)\<^sup>e"
definition f_eq where "f_eq \<equiv> (f = phi ** M *v alpha + b)\<^sup>e"
definition tau_dynamics_eq where "tau_dynamics_eq \<equiv> (tau = M_mass *v theta'' + C + tau_d)\<^sup>e"
definition m_mass_eq where "m_mass_eq \<equiv> (M_mass = H ** phi ** M ** transpose phi ** transpose H)\<^sup>e"
definition c_eq where "c_eq \<equiv> (C = H *v (M ** transpose phi *v a + b))\<^sup>e"
definition tau_d_eq where "tau_d_eq \<equiv> (tau_d = damping *v theta')\<^sup>e"
definition damping_eq where "damping_eq \<equiv> (damping = \<^bold>[[damping_1,0.0], [0.0,damping_2]\<^bold>])\<^sup>e"
definition b_1_eq where "b_1_eq \<equiv> (B_1 = B_3 ** T_3_2 ** T_2_1)\<^sup>e"
definition b_2_eq where "b_2_eq \<equiv> (B_2 = B_3 ** T_3_2)\<^sup>e"
definition n_eq where "n_eq \<equiv> (N = r_v1 + r_v2)\<^sup>e"
definition tau_ctrl_eq where "tau_ctrl_eq \<equiv> (tau = B_ctrl *v u)\<^sup>e"
definition M_mass_inv_eq where "M_mass_inv_eq \<equiv> (M_mass ** M_mass_inv = \<^bold>[[1,0],[0,1]\<^bold>])\<^sup>e"
definition x_j_1_eq where "x_j_1_eq \<equiv> (X_J_1 = \<^bold>[[1,0,0,0,0,0],
  [0,cos(theta$0),-sin(theta$0),0,0,0],
  [0,sin(theta$0),cos(theta$0),0,0,0],
  [0,0,0,1,0,0],
  [0,0,0,0,cos(theta$0),-sin(theta$0)],
  [0,0,0,0,sin(theta$0),cos(theta$0)]\<^bold>])\<^sup>e"
definition x_j_2_eq where "x_j_2_eq \<equiv> (X_J_2 = \<^bold>[[1,0,0,0,0,0],
  [0,cos(theta$1),-sin(theta$1),0,0,0],
  [0,sin(theta$1),cos(theta$1),0,0,0],
  [0,0,0,1,0,0],
  [0,0,0,0,cos(theta$1),-sin(theta$1)],
  [0,0,0,0,sin(theta$1),cos(theta$1)]\<^bold>])\<^sup>e"

(* === END auto-generated === *)

lemma two_eq_zero[simp]: "((2::2) = 0)" by simp
(* Plant ODE: theta'' = M_mass_inv * (B_ctrl * u - C - damping * theta').
   Derived from the generated equations tau_dynamics_eq (M_mass * theta'' + C + tau_d = tau),
   tau_d_eq (tau_d = damping * theta') and tau_ctrl_eq (tau = B_ctrl * u), solved for theta''. *)
definition Plant where
  "Plant \<equiv> { theta` = theta', theta'` = M_mass_inv *v ((B_ctrl *v u) - C - damping *v theta') }"


definition n_dof :: "(real ^'n::finite \<Longrightarrow> 'st) \<Rightarrow> nat" where
  "n_dof (_::real ^'n \<Longrightarrow> 'st) \<equiv> CARD('n)"

definition m_inputs :: "(real mat['n::finite,'m::finite] \<Longrightarrow> 'st) \<Rightarrow> nat" where
  "m_inputs (_::real mat['n,'m] \<Longrightarrow> 'st) \<equiv> CARD('m)"

definition is_underactuated :: "nat \<Rightarrow> nat \<Rightarrow> bool" where
  "is_underactuated n m \<equiv> m < n"

theorem acrobot_is_underactuated:
  shows "is_underactuated (CARD(2)) (CARD(1))"
  unfolding is_underactuated_def
  by simp


lemma B_ctrl_underactuated:
  shows "m_inputs B_ctrl < n_dof theta"
  unfolding n_dof_def m_inputs_def by simp


lemma state_dim_is_4: "2 * n_dof theta = (4::nat)"
  unfolding n_dof_def by simp


definition degree_of_underactuation :: "nat \<Rightarrow> nat \<Rightarrow> nat" where
  "degree_of_underactuation n m \<equiv> n - m"

theorem acrobot_underactuation_degree:
  shows "degree_of_underactuation (n_dof theta) (m_inputs B_ctrl) = 1"
  unfolding degree_of_underactuation_def n_dof_def m_inputs_def
  by simp

(* A_lin: 4x4 linearized state matrix for the second-order system
   x = [theta, theta']^T. Parameterised by the 2x2 stiffness matrix
   K = M_mass_inv * (d(gravity)/d(theta)) and the 2x2 velocity block
   G = - M_mass_inv * damping, both evaluated at an equilibrium.
   Upper-right identity: theta' = d(theta)/dt.
   Lower-left K block: linearized acceleration from position.
   Lower-right G block: linearized acceleration from velocity (joint damping). *)
definition A_lin :: "real mat[2,2] \<Rightarrow> real mat[2,2] \<Rightarrow> real mat[4,4]" where
  "A_lin K G \<equiv> \<^bold>[[0,0,1,0],
    [0,0,0,1],
    [K$0$0, K$0$1, G$0$0, G$0$1],
    [K$1$0, K$1$1, G$1$0, G$1$1]\<^bold>]"

(* B_lin: 4x1 linearized input matrix. Parameterised by L = M_mass_inv * B_ctrl.
   Zeros in rows 0-1: control does not directly affect position.
   Rows 2-3: control effect on acceleration via inverse mass matrix. *)
definition B_lin :: "real mat[2,1] \<Rightarrow> real mat[4,1]" where
  "B_lin L \<equiv> \<^bold>[[0],
    [0],
    [L$0$0],
    [L$1$0]\<^bold>]"

(* B_lin_from_B_ctrl: constructs the 4x1 linearized B from the 2x2 inverse
   mass matrix and the 2x1 control input matrix: L = M_inv * B_ctrl. *)
definition B_lin_from_B_ctrl :: "real mat[2,2] \<Rightarrow> real mat[2,1] \<Rightarrow> real mat[4,1]" where
  "B_lin_from_B_ctrl M_inv B \<equiv> B_lin (M_inv ** B)"

(* Controllability matrix C = [B | AB | A^2B | A^3B] for a 4-state, 1-input system.
   Full rank (det != 0) means the system is controllable (Kalman rank condition). *)
definition controllability_matrix_4x1 ::
  "real mat[4,4] \<Rightarrow> real mat[4,1] \<Rightarrow> real mat[4,4]" where
  "controllability_matrix_4x1 A B \<equiv>
    (let AB = A ** B in
     let A2B = A ** AB in
     let A3B = A ** A2B in
       \<^bold>[[B$0$0,  AB$0$0,  A2B$0$0,  A3B$0$0],
         [B$1$0,  AB$1$0,  A2B$1$0,  A3B$1$0],
         [B$2$0,  AB$2$0,  A2B$2$0,  A3B$2$0],
         [B$3$0,  AB$3$0,  A2B$3$0,  A3B$3$0]\<^bold>])"

(* Controllability: det of the 4x4 Kalman controllability matrix is non-zero. *)
definition is_controllable :: "real mat[4,4] \<Rightarrow> real mat[4,1] \<Rightarrow> bool" where
  "is_controllable A B \<equiv> det (controllability_matrix_4x1 A B) \<noteq> 0"

lemma four_eq_zero: "((4::4) = 0)" by simp

lemma one_eq_zero1: "((1::1) = 0)"
proof -
  have "(0::1) \<in> (UNIV :: 1 set)" by simp
  then have "(0::1) \<in> ({1} :: 1 set)" by simp
  then have "(0::1) = (1::1)" by simp
  then show ?thesis by (rule sym)
qed

end


(* Equilibrium configurations of the acrobot (joint angles).
   The generated coordinates are ordered tip to base: theta$0 is the elbow, theta$1 the shoulder.
   Upward: shoulder at pi (link 1 pointing up), elbow at 0 (link 2 aligned).
   Downward: both joints at 0 (both links hanging down). *)
definition upward_equilibrium :: "real ^2" where
  "upward_equilibrium \<equiv> \<chi> i. if i = 1 then pi else 0"

definition downward_equilibrium :: "real ^2" where
  "downward_equilibrium \<equiv> \<chi> i. 0"

context proof_solution_system
begin

subsection \<open>Upright equilibrium: numeric controllability check\<close>

(* B_ctrl_upright: control input matrix from the p-model (ControlledMotor on
   elbow joint). Same as b_ctrl_init but as a pure value outside the dataspace.
   [1,0]^T: actuator applies torque to elbow (joint 1), not shoulder (joint 0). *)
definition B_ctrl_upright :: "real mat[2,1]" where
  "B_ctrl_upright \<equiv> \<^bold>[[1], [0]\<^bold>]"

(* M_mass_inv_upright: inverse of the 2x2 joint-space mass matrix M_mass
   evaluated at the upright equilibrium (theta = (pi, 0), theta' = 0).
   M_mass = H * phi * M * phi^T * H^T from the generated equations (m_mass_eq),
   with physical parameters: m1=1kg, m2=1kg, l1=1m, l2=2m, lc1=0.5m, lc2=1m,
   Iyy1=0.083, Iyy2=0.333. Exact rationals from inverting M_mass at equilibrium:
   e.g. 2000/333 = 1/(m1*lc1^2 + Iyy1 + ...) after numerically computed analytic inversion. *)
definition M_mass_inv_upright :: "real mat[2,2]" where
  "M_mass_inv_upright \<equiv> \<^bold>[[2000/333, -1000/333],
    [-1000/333, 1333000/776889]\<^bold>]"

(* K_upright: linearized gravity-stiffness matrix at the upright equilibrium.
   K = M_mass_inv * d(g(theta))/d(theta) evaluated at theta = (pi, 0).
   The gravity terms involve m*g*lc*cos(theta), so their derivatives at
   theta=pi give the entries. These rationals arise from the product of
   M_mass_inv_upright with the gravity Jacobian using g=9.81. *)
definition K_upright :: "real mat[2,2]" where
  "K_upright \<equiv> \<^bold>[[1090/37, -545/37],
    [-1090000/86321, 1089455/86321]\<^bold>]"

(* L_upright: precomputed value of M_mass_inv_upright ** B_ctrl_upright.
   Defined concretely to avoid repeated matrix multiplication during proof checking. *)
definition L_upright :: "real mat[2,1]" where
  "L_upright \<equiv> \<^bold>[[2000/333], [-1000/333]\<^bold>]"

lemma L_upright_product: "M_mass_inv_upright ** B_ctrl_upright = L_upright"
proof -
  show ?thesis
    unfolding L_upright_def M_mass_inv_upright_def B_ctrl_upright_def
      matrix_matrix_mult_def
    apply (subst sum_2)
    apply (simp add: algebra_simps two_eq_zero)
    apply vector
    apply (intro allI)
    by (smt (verit) B_ctrl_underactuated Mat_lookup card_num1 cross3_simps(11)
        divide_eq_0_iff divide_self_if exhaust_2 m_inputs_def n_dof_def nat_of_0
        nat_of_1 nonzero_mult_div_cancel_left nth_Cons_0 nth_Cons_Suc num1_eq1
        numeral_nat(7) times_divide_eq_right two_eq_zero)
qed

(* damping_upright: the damping matrix of the generated model (damping_init),
   0.1 on each joint, as a pure value outside the dataspace. *)
definition damping_upright :: "real mat[2,2]" where
  "damping_upright \<equiv> \<^bold>[[1/10, 0],
    [0, 1/10]\<^bold>]"

lemma damping_of_generated_model:
  assumes "damping_init s"
  shows "damping<s> = damping_upright"
  using assms unfolding damping_init_def damping_upright_def by simp

(* G_upright: velocity block of the linearised system at the upright equilibrium,
   - M_mass_inv_upright ** damping_upright. *)
definition G_upright :: "real mat[2,2]" where
  "G_upright \<equiv> \<^bold>[[- (200/333), 100/333],
    [100/333, - (133300/776889)]\<^bold>]"

lemma G_upright_product: "- (M_mass_inv_upright ** damping_upright) = G_upright"
  unfolding G_upright_def
  apply (vector matrix_matrix_mult_def M_mass_inv_upright_def damping_upright_def sum_2)
  apply (intro allI)
  subgoal for i j
    using exhaust_2[of i] exhaust_2[of j]
    by (elim disjE; simp add: M_mass_inv_upright_def damping_upright_def matrix_matrix_mult_def sum_2)
  done

(* The columns B, A B, A^2 B, A^3 B of the controllability matrix at the upright equilibrium,
   with A = A_lin K_upright G_upright and B = B_lin L_upright, as exact rationals. *)
definition AB_upright :: "real mat[4,1]" where
  "AB_upright \<equiv> \<^bold>[[2000/333],
    [- (1000/333)],
    [- (500000/110889)],
    [599900000/258704037]\<^bold>]"

definition A2B_upright :: "real mat[4,1]" where
  "A2B_upright \<equiv> \<^bold>[[- (500000/110889)],
    [599900000/258704037],
    [19346492725000/86148444321],
    [- (23212143749455000/200984320600893)]\<^bold>]"

definition A3B_upright :: "real mat[4,1]" where
  "A3B_upright \<equiv> \<^bold>[[19346492725000/86148444321],
    [- (23212143749455000/200984320600893)],
    [- (22524515534861000000/66927778760097369)],
    [27084204920063658500000/156142507847307161877]\<^bold>]"

definition C_upright :: "real mat[4,4]" where
  "C_upright \<equiv> \<^bold>[[0, 2000/333, - (500000/110889), 19346492725000/86148444321],
    [0, - (1000/333), 599900000/258704037, - (23212143749455000/200984320600893)],
    [2000/333, - (500000/110889), 19346492725000/86148444321, - (22524515534861000000/66927778760097369)],
    [- (1000/333), 599900000/258704037, - (23212143749455000/200984320600893), 27084204920063658500000/156142507847307161877]\<^bold>]"

(* C_upright_inv: the inverse of C_upright, computed outside Isabelle and checked below. *)
definition C_upright_inv :: "real mat[4,4]" where
  "C_upright_inv \<equiv> \<^bold>[[16016711/22846730, 16022711/11423365, 13733749327/2284673000, 5341340509/456934600],
    [13701087327/2284673000, 5227037670529/448252842600, - (93320/2241264213), - (186640/2241264213)],
    [- (3109889/22846730), - (31282137199/112063210650), - (1806036212297/11206321065000), - (1806036212297/5603160532500)],
    [- (1812482037/11423365000), - (197646863033/622573392500), - (201386893/62257339250), - (201386893/31128669625)]\<^bold>]"

lemma AB_upright: "A_lin K_upright G_upright ** B_lin L_upright = AB_upright"
  unfolding AB_upright_def
  apply (vector matrix_matrix_mult_def A_lin_def B_lin_def sum_4)
  apply (intro allI)
  subgoal for i
    using exhaust_4[of i]
    by (elim disjE; simp add: A_lin_def B_lin_def K_upright_def G_upright_def L_upright_def matrix_matrix_mult_def sum_4 sum_2 four_eq_zero one_eq_zero1)
  done

lemma A2B_upright: "A_lin K_upright G_upright ** AB_upright = A2B_upright"
  unfolding A2B_upright_def
  apply (vector matrix_matrix_mult_def A_lin_def AB_upright_def sum_4)
  apply (intro allI)
  subgoal for i
    using exhaust_4[of i]
    by (elim disjE; simp add: A_lin_def AB_upright_def K_upright_def G_upright_def matrix_matrix_mult_def sum_4 sum_2 four_eq_zero one_eq_zero1)
  done

lemma A3B_upright: "A_lin K_upright G_upright ** A2B_upright = A3B_upright"
  unfolding A3B_upright_def
  apply (vector matrix_matrix_mult_def A_lin_def A2B_upright_def sum_4)
  apply (intro allI)
  subgoal for i
    using exhaust_4[of i]
    by (elim disjE; simp add: A_lin_def A2B_upright_def K_upright_def G_upright_def matrix_matrix_mult_def sum_4 sum_2 four_eq_zero one_eq_zero1)
  done

lemma C_upright:
  "controllability_matrix_4x1 (A_lin K_upright G_upright) (B_lin L_upright) = C_upright"
  unfolding controllability_matrix_4x1_def Let_def AB_upright A2B_upright A3B_upright
  by (simp add: C_upright_def B_lin_def L_upright_def AB_upright_def A2B_upright_def A3B_upright_def four_eq_zero one_eq_zero1)

lemma C_upright_inverse: "C_upright_inv ** C_upright = mat 1"
  apply (vector matrix_matrix_mult_def C_upright_def C_upright_inv_def mat_def sum_4)
  apply (intro allI)
  subgoal for i j
    using exhaust_4[of i] exhaust_4[of j]
    by (elim disjE; simp add: C_upright_def C_upright_inv_def matrix_matrix_mult_def sum_4 sum_2 four_eq_zero one_eq_zero1)
  done

(* A matrix with a left inverse has a non-zero determinant. *)
lemma det_C_upright: "det C_upright \<noteq> 0"
  using C_upright_inverse invertible_left_inverse invertible_det_nz by blast

lemma acrobot_upright_controllable:
  shows "is_controllable (A_lin K_upright (- (M_mass_inv_upright ** damping_upright)))
    (B_lin_from_B_ctrl M_mass_inv_upright B_ctrl_upright)"
  unfolding B_lin_from_B_ctrl_def L_upright_product G_upright_product is_controllable_def C_upright
  by (rule det_C_upright)

(* The damping matrix of the theorem is the one of the generated model: damping_init holds at s. *)
theorem acrobot_controllability_upward:
  fixes s :: 'st
  assumes "theta<s> = upward_equilibrium"
  assumes "theta'<s> = 0"
  assumes m_inv_upright: "M_mass_inv<s> = M_mass_inv_upright"
  assumes b_ctrl_upright: "B_ctrl<s> = B_ctrl_upright"
  assumes damping_generated: "damping_init s"
  shows "is_controllable (A_lin K_upright (- (M_mass_inv<s> ** damping<s>)))
    (B_lin_from_B_ctrl (M_mass_inv<s>) (B_ctrl<s>))"
proof -
  show ?thesis
    using acrobot_upright_controllable
    by (simp add: m_inv_upright b_ctrl_upright damping_of_generated_model[OF damping_generated])
qed

end

end
