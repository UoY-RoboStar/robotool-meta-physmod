#ifndef SimAcrobot_SwingUpLQR_PI_PI__H
#define SimAcrobot_SwingUpLQR_PI_PI__H
// This is the generated header file

#ifndef _POSIX_C_SOURCE
#define _POSIX_C_SOURCE 200112L
#endif

#include <stdio.h>
#include <stdbool.h>
#include <stdlib.h>
#include <unistd.h>
#include <errno.h>
#include <string.h>
#include <math.h>
#include <string.h>
#include <pthread.h>
#include <time.h>
#include <ctype.h>

#define DEBUG

#ifdef DEBUG
# define DPRINTF(arg) printf arg
#else
# define DPRINTF(arg)
#endif

#define err_abort(code,text) do { \
	fprintf(stderr, "%s at \"%s\":%d: %s\n", \
		text, __FILE__, __LINE__, strerror(code)); \
	abort(); \
	} while(0)

#define errno_abort(text) do { \
	fprintf(stderr, "%s at \"%s\":%d: %s\n", \
		text, __FILE__, __LINE__, strerror(errno)); \
	abort(); \
	} while (0)

extern FILE* log_file;

// Temporary solution to trim strings taken from http://www.martinbroadhurst.com/trim-a-string-in-c.html

char *ltrim(char *str, const char *seps);
char *rtrim(char *str, const char *seps);
char *trim(char *str, const char *seps);
char* concat(char *str1, char *str2);

#define MAX_SEQ_SIZE 32
#define MAXQUEUE 32




/* Representation of enum STATUS */

typedef enum STATUS_Type {
	STATUS_ENTER_STATE,
	STATUS_ENTER_CHILDREN,
	STATUS_EXECUTE_STATE,
	STATUS_EXIT_CHILDREN,
	STATUS_EXIT_STATE,
	STATUS_INACTIVE,
} STATUS_Type;

typedef union STATUS_Data {
} STATUS_Data;

typedef struct STATUS_Enum {
	STATUS_Type type;
	STATUS_Data data;
} STATUS_Enum;

STATUS_Enum create_STATUS_ENTER_STATE();
STATUS_Enum create_STATUS_ENTER_CHILDREN();
STATUS_Enum create_STATUS_EXECUTE_STATE();
STATUS_Enum create_STATUS_EXIT_CHILDREN();
STATUS_Enum create_STATUS_EXIT_STATE();
STATUS_Enum create_STATUS_INACTIVE();
/* Representation of enum RESULT */

typedef enum RESULT_Type {
	RESULT_WAIT,
	RESULT_CONT,
} RESULT_Type;

typedef union RESULT_Data {
} RESULT_Data;

typedef struct RESULT_Enum {
	RESULT_Type type;
	RESULT_Data data;
} RESULT_Enum;

RESULT_Enum create_RESULT_WAIT();
RESULT_Enum create_RESULT_CONT();
/* Representation of enum TRANSITIONS_stm_ref0 */

typedef enum TRANSITIONS_stm_ref0_Type {
	TRANSITIONS_stm_ref0_NONE,
	TRANSITIONS_stm_ref0_stm_ref0_t_balance_to_clamp,
	TRANSITIONS_stm_ref0_stm_ref0_t_range_to_output,
	TRANSITIONS_stm_ref0_stm_ref0_t_clamp_high,
	TRANSITIONS_stm_ref0_stm_ref0_t_swing_to_clamp,
	TRANSITIONS_stm_ref0_stm_ref0_t_clamp_low,
	TRANSITIONS_stm_ref0_stm_ref0_t_low_to_output,
	TRANSITIONS_stm_ref0_stm_ref0_t_balance,
	TRANSITIONS_stm_ref0_stm_ref0_t_in_range,
	TRANSITIONS_stm_ref0_stm_ref0_t_to_mode,
	TRANSITIONS_stm_ref0_stm_ref0_t_init,
	TRANSITIONS_stm_ref0_stm_ref0_t_output_to_wait,
	TRANSITIONS_stm_ref0_stm_ref0_t_recv_sensors,
	TRANSITIONS_stm_ref0_stm_ref0_t_high_to_output,
	TRANSITIONS_stm_ref0_stm_ref0_t_swing,
} TRANSITIONS_stm_ref0_Type;

typedef union TRANSITIONS_stm_ref0_Data {
} TRANSITIONS_stm_ref0_Data;

typedef struct TRANSITIONS_stm_ref0_Enum {
	TRANSITIONS_stm_ref0_Type type;
	TRANSITIONS_stm_ref0_Data data;
} TRANSITIONS_stm_ref0_Enum;

TRANSITIONS_stm_ref0_Enum create_TRANSITIONS_stm_ref0_NONE();
TRANSITIONS_stm_ref0_Enum create_TRANSITIONS_stm_ref0_stm_ref0_t_balance_to_clamp();
TRANSITIONS_stm_ref0_Enum create_TRANSITIONS_stm_ref0_stm_ref0_t_range_to_output();
TRANSITIONS_stm_ref0_Enum create_TRANSITIONS_stm_ref0_stm_ref0_t_clamp_high();
TRANSITIONS_stm_ref0_Enum create_TRANSITIONS_stm_ref0_stm_ref0_t_swing_to_clamp();
TRANSITIONS_stm_ref0_Enum create_TRANSITIONS_stm_ref0_stm_ref0_t_clamp_low();
TRANSITIONS_stm_ref0_Enum create_TRANSITIONS_stm_ref0_stm_ref0_t_low_to_output();
TRANSITIONS_stm_ref0_Enum create_TRANSITIONS_stm_ref0_stm_ref0_t_balance();
TRANSITIONS_stm_ref0_Enum create_TRANSITIONS_stm_ref0_stm_ref0_t_in_range();
TRANSITIONS_stm_ref0_Enum create_TRANSITIONS_stm_ref0_stm_ref0_t_to_mode();
TRANSITIONS_stm_ref0_Enum create_TRANSITIONS_stm_ref0_stm_ref0_t_init();
TRANSITIONS_stm_ref0_Enum create_TRANSITIONS_stm_ref0_stm_ref0_t_output_to_wait();
TRANSITIONS_stm_ref0_Enum create_TRANSITIONS_stm_ref0_stm_ref0_t_recv_sensors();
TRANSITIONS_stm_ref0_Enum create_TRANSITIONS_stm_ref0_stm_ref0_t_high_to_output();
TRANSITIONS_stm_ref0_Enum create_TRANSITIONS_stm_ref0_stm_ref0_t_swing();
/* Representation of enum STATES_stm_ref0 */

typedef enum STATES_stm_ref0_Type {
	STATES_stm_ref0_NONE,
	STATES_stm_ref0_Wait,
	STATES_stm_ref0_Compute,
	STATES_stm_ref0_SwingUp,
	STATES_stm_ref0_Balance,
	STATES_stm_ref0_ClampHigh,
	STATES_stm_ref0_ClampLow,
	STATES_stm_ref0_InRange,
	STATES_stm_ref0_Output,
} STATES_stm_ref0_Type;

typedef union STATES_stm_ref0_Data {
} STATES_stm_ref0_Data;

typedef struct STATES_stm_ref0_Enum {
	STATES_stm_ref0_Type type;
	STATES_stm_ref0_Data data;
} STATES_stm_ref0_Enum;

STATES_stm_ref0_Enum create_STATES_stm_ref0_NONE();
STATES_stm_ref0_Enum create_STATES_stm_ref0_Wait();
STATES_stm_ref0_Enum create_STATES_stm_ref0_Compute();
STATES_stm_ref0_Enum create_STATES_stm_ref0_SwingUp();
STATES_stm_ref0_Enum create_STATES_stm_ref0_Balance();
STATES_stm_ref0_Enum create_STATES_stm_ref0_ClampHigh();
STATES_stm_ref0_Enum create_STATES_stm_ref0_ClampLow();
STATES_stm_ref0_Enum create_STATES_stm_ref0_InRange();
STATES_stm_ref0_Enum create_STATES_stm_ref0_Output();
/* Representation of record AcrobotSensorState */
struct AcrobotSensorState {
	float elbowAngle;
	float elbowVelocity;
	float shoulderAngle;
	float shoulderVelocity;
};
/* Representation of record stm_ref0_state */
struct stm_ref0_state {
	bool done;
	STATES_stm_ref0_Enum state;
	STATES_stm_ref0_Enum target_state;
	STATUS_Enum status;
	bool en_AcrobotSwingUpLQR_SwingUp_1_done;
	int en_AcrobotSwingUpLQR_SwingUp_1_counter;
	bool en_AcrobotSwingUpLQR_InRange_1_done;
	int en_AcrobotSwingUpLQR_InRange_1_counter;
	bool en_AcrobotSwingUpLQR_ClampHigh_1_done;
	int en_AcrobotSwingUpLQR_ClampHigh_1_counter;
	bool en_AcrobotSwingUpLQR_ClampLow_1_done;
	int en_AcrobotSwingUpLQR_ClampLow_1_counter;
	bool en_AcrobotSwingUpLQR_Balance_1_done;
	int en_AcrobotSwingUpLQR_Balance_1_counter;
	bool en_AcrobotSwingUpLQR_Compute_1_done;
	int en_AcrobotSwingUpLQR_Compute_1_counter;
	bool en_AcrobotSwingUpLQR_Output_1_done;
	int en_AcrobotSwingUpLQR_Output_1_counter;
	bool tr_AcrobotSwingUpLQR_t_output_to_wait_done;
	int tr_AcrobotSwingUpLQR_t_output_to_wait_counter;
	bool tr_AcrobotSwingUpLQR_t_recv_sensors_done;
	int tr_AcrobotSwingUpLQR_t_recv_sensors_counter;
};
/* Representation of enum M_AcrobotSwingUpLQRModule_output */

typedef enum M_AcrobotSwingUpLQRModule_output_Type {
	M_AcrobotSwingUpLQRModule_output_ApplyTorque,
	M_AcrobotSwingUpLQRModule_output__done_,
} M_AcrobotSwingUpLQRModule_output_Type;

typedef struct M_AcrobotSwingUpLQRModule_output_ApplyTorque_Data {
	float v1;
} M_AcrobotSwingUpLQRModule_output_ApplyTorque_Data;

typedef union M_AcrobotSwingUpLQRModule_output_Data {
	M_AcrobotSwingUpLQRModule_output_ApplyTorque_Data ApplyTorque;
} M_AcrobotSwingUpLQRModule_output_Data;

typedef struct M_AcrobotSwingUpLQRModule_output_Enum {
	M_AcrobotSwingUpLQRModule_output_Type type;
	M_AcrobotSwingUpLQRModule_output_Data data;
} M_AcrobotSwingUpLQRModule_output_Enum;

M_AcrobotSwingUpLQRModule_output_Enum create_M_AcrobotSwingUpLQRModule_output_ApplyTorque(float v1);
M_AcrobotSwingUpLQRModule_output_Enum create_M_AcrobotSwingUpLQRModule_output__done_();
/* Representation of enum stm_ref0_output */

typedef enum stm_ref0_output_Type {
	stm_ref0_output_ApplyTorque,
	stm_ref0_output__done_,
} stm_ref0_output_Type;

typedef struct stm_ref0_output_ApplyTorque_Data {
	float v1;
} stm_ref0_output_ApplyTorque_Data;

typedef union stm_ref0_output_Data {
	stm_ref0_output_ApplyTorque_Data ApplyTorque;
} stm_ref0_output_Data;

typedef struct stm_ref0_output_Enum {
	stm_ref0_output_Type type;
	stm_ref0_output_Data data;
} stm_ref0_output_Enum;

stm_ref0_output_Enum create_stm_ref0_output_ApplyTorque(float v1);
stm_ref0_output_Enum create_stm_ref0_output__done_();
/* Representation of enum C_ctrl_ref0_output */

typedef enum C_ctrl_ref0_output_Type {
	C_ctrl_ref0_output_ApplyTorque,
	C_ctrl_ref0_output__done_,
} C_ctrl_ref0_output_Type;

typedef struct C_ctrl_ref0_output_ApplyTorque_Data {
	float v1;
} C_ctrl_ref0_output_ApplyTorque_Data;

typedef union C_ctrl_ref0_output_Data {
	C_ctrl_ref0_output_ApplyTorque_Data ApplyTorque;
} C_ctrl_ref0_output_Data;

typedef struct C_ctrl_ref0_output_Enum {
	C_ctrl_ref0_output_Type type;
	C_ctrl_ref0_output_Data data;
} C_ctrl_ref0_output_Enum;

C_ctrl_ref0_output_Enum create_C_ctrl_ref0_output_ApplyTorque(float v1);
C_ctrl_ref0_output_Enum create_C_ctrl_ref0_output__done_();
/* Representation of record stm_ref0_inputstate */
struct stm_ref0_inputstate {
	bool sensorUpdate;
	struct AcrobotSensorState sensorUpdate_value;
	int _clock_C;
	TRANSITIONS_stm_ref0_Enum _transition_;
};
/* Representation of record stm_ref0_memory */
struct stm_ref0_memory {
	float m1;
	float q2;
	float C1;
	float a2;
	float y;
	float x_err1;
	float S33;
	float a3;
	float elbow_velocity;
	float cos_q1_q2;
	float E_tilde;
	float k_d;
	float sin_q2;
	float u_e;
	float tau;
	float M11;
	float Ic2;
	float S03;
	float x_err2;
	float S02;
	float elbow_angle;
	float m2;
	float k_e;
	float wrap_tmp;
	float balancing_threshold;
	float lc2;
	float S11;
	float dq2;
	float dq1;
	float K3;
	float cos_q1;
	float TAU_MAX;
	float l2;
	float x_err0;
	float shoulder_velocity;
	float lc1;
	float g;
	float M12;
	float C2;
	float q1;
	float det;
	float K2;
	float tau_raw;
	float E_desired;
	float K0;
	float E;
	float k_p;
	float S01;
	float l1;
	float cos_q2;
	float sin_q1;
	float Ic1;
	float shoulder_angle;
	float TWO_PI;
	float S12;
	float PI;
	float u_p;
	float M22;
	float K1;
	float PE;
	struct AcrobotSensorState su;
	float S13;
	bool near_upright;
	float S23;
	float cost;
	float x_err3;
	float sin_q1_q2;
	float S00;
	float S22;
	float KE;
};
/* Representation of enum M_AcrobotSwingUpLQRModule_input */

typedef enum M_AcrobotSwingUpLQRModule_input_Type {
	M_AcrobotSwingUpLQRModule_input_sensorUpdate,
	M_AcrobotSwingUpLQRModule_input__done_,
	M_AcrobotSwingUpLQRModule_input__terminate_,
} M_AcrobotSwingUpLQRModule_input_Type;

typedef struct M_AcrobotSwingUpLQRModule_input_sensorUpdate_Data {
	struct AcrobotSensorState v1;
} M_AcrobotSwingUpLQRModule_input_sensorUpdate_Data;

typedef union M_AcrobotSwingUpLQRModule_input_Data {
	M_AcrobotSwingUpLQRModule_input_sensorUpdate_Data sensorUpdate;
} M_AcrobotSwingUpLQRModule_input_Data;

typedef struct M_AcrobotSwingUpLQRModule_input_Enum {
	M_AcrobotSwingUpLQRModule_input_Type type;
	M_AcrobotSwingUpLQRModule_input_Data data;
} M_AcrobotSwingUpLQRModule_input_Enum;

M_AcrobotSwingUpLQRModule_input_Enum create_M_AcrobotSwingUpLQRModule_input_sensorUpdate(struct AcrobotSensorState v1);
M_AcrobotSwingUpLQRModule_input_Enum create_M_AcrobotSwingUpLQRModule_input__done_();
M_AcrobotSwingUpLQRModule_input_Enum create_M_AcrobotSwingUpLQRModule_input__terminate_();
/* Representation of enum stm_ref0_input */

typedef enum stm_ref0_input_Type {
	stm_ref0_input_sensorUpdate,
	stm_ref0_input__done_,
	stm_ref0_input__terminate_,
} stm_ref0_input_Type;

typedef struct stm_ref0_input_sensorUpdate_Data {
	struct AcrobotSensorState v1;
} stm_ref0_input_sensorUpdate_Data;

typedef union stm_ref0_input_Data {
	stm_ref0_input_sensorUpdate_Data sensorUpdate;
} stm_ref0_input_Data;

typedef struct stm_ref0_input_Enum {
	stm_ref0_input_Type type;
	stm_ref0_input_Data data;
} stm_ref0_input_Enum;

stm_ref0_input_Enum create_stm_ref0_input_sensorUpdate(struct AcrobotSensorState v1);
stm_ref0_input_Enum create_stm_ref0_input__done_();
stm_ref0_input_Enum create_stm_ref0_input__terminate_();
/* Representation of enum C_ctrl_ref0_input */

typedef enum C_ctrl_ref0_input_Type {
	C_ctrl_ref0_input_sensorUpdate,
	C_ctrl_ref0_input__done_,
	C_ctrl_ref0_input__terminate_,
} C_ctrl_ref0_input_Type;

typedef struct C_ctrl_ref0_input_sensorUpdate_Data {
	struct AcrobotSensorState v1;
} C_ctrl_ref0_input_sensorUpdate_Data;

typedef union C_ctrl_ref0_input_Data {
	C_ctrl_ref0_input_sensorUpdate_Data sensorUpdate;
} C_ctrl_ref0_input_Data;

typedef struct C_ctrl_ref0_input_Enum {
	C_ctrl_ref0_input_Type type;
	C_ctrl_ref0_input_Data data;
} C_ctrl_ref0_input_Enum;

C_ctrl_ref0_input_Enum create_C_ctrl_ref0_input_sensorUpdate(struct AcrobotSensorState v1);
C_ctrl_ref0_input_Enum create_C_ctrl_ref0_input__done_();
C_ctrl_ref0_input_Enum create_C_ctrl_ref0_input__terminate_();

/* Records encoding a channel */
typedef struct stm_ref0_input_Enum_Channel stm_ref0_input_Enum_Channel;
void send_stm_ref0_input_Enum_Channel(stm_ref0_input_Enum_Channel* ch, stm_ref0_input_Enum value);
stm_ref0_input_Enum receive_stm_ref0_input_Enum_Channel(stm_ref0_input_Enum_Channel* ch);

typedef struct stm_ref0_output_Enum_Channel stm_ref0_output_Enum_Channel;
void send_stm_ref0_output_Enum_Channel(stm_ref0_output_Enum_Channel* ch, stm_ref0_output_Enum value);
stm_ref0_output_Enum receive_stm_ref0_output_Enum_Channel(stm_ref0_output_Enum_Channel* ch);

typedef struct C_ctrl_ref0_output_Enum_Channel C_ctrl_ref0_output_Enum_Channel;
void send_C_ctrl_ref0_output_Enum_Channel(C_ctrl_ref0_output_Enum_Channel* ch, C_ctrl_ref0_output_Enum value);
C_ctrl_ref0_output_Enum receive_C_ctrl_ref0_output_Enum_Channel(C_ctrl_ref0_output_Enum_Channel* ch);

typedef struct M_AcrobotSwingUpLQRModule_input_Enum_Channel M_AcrobotSwingUpLQRModule_input_Enum_Channel;
void send_M_AcrobotSwingUpLQRModule_input_Enum_Channel(M_AcrobotSwingUpLQRModule_input_Enum_Channel* ch, M_AcrobotSwingUpLQRModule_input_Enum value);
M_AcrobotSwingUpLQRModule_input_Enum receive_M_AcrobotSwingUpLQRModule_input_Enum_Channel(M_AcrobotSwingUpLQRModule_input_Enum_Channel* ch);

typedef struct M_AcrobotSwingUpLQRModule_output_Enum_Channel M_AcrobotSwingUpLQRModule_output_Enum_Channel;
void send_M_AcrobotSwingUpLQRModule_output_Enum_Channel(M_AcrobotSwingUpLQRModule_output_Enum_Channel* ch, M_AcrobotSwingUpLQRModule_output_Enum value);
M_AcrobotSwingUpLQRModule_output_Enum receive_M_AcrobotSwingUpLQRModule_output_Enum_Channel(M_AcrobotSwingUpLQRModule_output_Enum_Channel* ch);

typedef struct C_ctrl_ref0_input_Enum_Channel C_ctrl_ref0_input_Enum_Channel;
void send_C_ctrl_ref0_input_Enum_Channel(C_ctrl_ref0_input_Enum_Channel* ch, C_ctrl_ref0_input_Enum value);
C_ctrl_ref0_input_Enum receive_C_ctrl_ref0_input_Enum_Channel(C_ctrl_ref0_input_Enum_Channel* ch);


/* Records grouping channels per parallel block */
typedef struct stm_stm_ref0_Channels stm_stm_ref0_Channels;

typedef struct control_Channels control_Channels;

typedef struct ctrl_ctrl_ref0_thread_Channels ctrl_ctrl_ref0_thread_Channels;

typedef struct mod_AcrobotSwingUpLQRModule_thread_Channels mod_AcrobotSwingUpLQRModule_thread_Channels;


/* Declaration of function signatures */
char* print_STATUS(STATUS_Enum* value);
void mod_AcrobotSwingUpLQRModule_step(C_ctrl_ref0_input_Enum_Channel* start_ctrl_ref0
                                      , C_ctrl_ref0_output_Enum_Channel* end_ctrl_ref0);
RESULT_Enum en_AcrobotSwingUpLQR_ClampLow_1(struct stm_ref0_state* state, struct stm_ref0_inputstate* inputstate, struct stm_ref0_memory* memory, stm_ref0_output_Enum_Channel* output);
void ctrl_ctrl_ref0_step(stm_ref0_input_Enum_Channel* start_stm_ref0
                         , stm_ref0_output_Enum_Channel* end_stm_ref0);
RESULT_Enum AcrobotSwingUpLQR_j_clamp(struct stm_ref0_state* state, struct stm_ref0_inputstate* inputstate, struct stm_ref0_memory* memorystate, stm_ref0_output_Enum_Channel* output);
RESULT_Enum AcrobotSwingUpLQR_j_mode(struct stm_ref0_state* state, struct stm_ref0_inputstate* inputstate, struct stm_ref0_memory* memorystate, stm_ref0_output_Enum_Channel* output);
char* print_stm_ref0_state(struct stm_ref0_state* state);
RESULT_Enum tr_AcrobotSwingUpLQR_t_output_to_wait(struct stm_ref0_state* state, struct stm_ref0_inputstate* inputstate, struct stm_ref0_memory* memory, stm_ref0_output_Enum_Channel* output);
struct stm_ref0_state init_state();
struct stm_ref0_memory init_memorystate();
RESULT_Enum en_AcrobotSwingUpLQR_Compute_1(struct stm_ref0_state* state, struct stm_ref0_inputstate* inputstate, struct stm_ref0_memory* memory, stm_ref0_output_Enum_Channel* output);
RESULT_Enum tr_AcrobotSwingUpLQR_t_recv_sensors(struct stm_ref0_state* state, struct stm_ref0_inputstate* inputstate, struct stm_ref0_memory* memory, stm_ref0_output_Enum_Channel* output);
RESULT_Enum en_AcrobotSwingUpLQR_ClampHigh_1(struct stm_ref0_state* state, struct stm_ref0_inputstate* inputstate, struct stm_ref0_memory* memory, stm_ref0_output_Enum_Channel* output);
RESULT_Enum stm_stm_ref0_step(struct stm_ref0_state* state, struct stm_ref0_inputstate* inputstate, struct stm_ref0_memory* memorystate, stm_ref0_output_Enum_Channel* output);
struct stm_ref0_inputstate init_inputstate();
RESULT_Enum en_AcrobotSwingUpLQR_Output_1(struct stm_ref0_state* state, struct stm_ref0_inputstate* inputstate, struct stm_ref0_memory* memory, stm_ref0_output_Enum_Channel* output);
char* print_STATES_stm_ref0(STATES_stm_ref0_Enum* value);
RESULT_Enum en_AcrobotSwingUpLQR_Balance_1(struct stm_ref0_state* state, struct stm_ref0_inputstate* inputstate, struct stm_ref0_memory* memory, stm_ref0_output_Enum_Channel* output);
RESULT_Enum en_AcrobotSwingUpLQR_SwingUp_1(struct stm_ref0_state* state, struct stm_ref0_inputstate* inputstate, struct stm_ref0_memory* memory, stm_ref0_output_Enum_Channel* output);
RESULT_Enum en_AcrobotSwingUpLQR_InRange_1(struct stm_ref0_state* state, struct stm_ref0_inputstate* inputstate, struct stm_ref0_memory* memory, stm_ref0_output_Enum_Channel* output);

#endif