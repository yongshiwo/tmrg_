parameter int SLOW_CONTROL_HDR_WIDTH            = 4;
parameter int SLOW_CONTROL_RW_WIDTH             = 1;
parameter int SLOW_CONTROL_DEV_ADDR_WIDTH       = 9;
parameter int SLOW_CONTROL_MAX_REG_ADDR_WIDTH   = 7;
parameter int SLOW_CONTROL_MAX_DATA_WIDTH       = 16;

parameter bit[SLOW_CONTROL_HDR_WIDTH-1:0] SLOW_CONTROL_HDR = 4'b1010;
typedef enum bit  {
    SLOW_CONTROL_WR = 1'b0,
    SLOW_CONTROL_RD = 1'b1
} slow_control_rw_t;

typedef bit unsigned [SLOW_CONTROL_HDR_WIDTH-1:0]           slow_control_hdr_t;
typedef bit unsigned [SLOW_CONTROL_DEV_ADDR_WIDTH-1:0]      slow_control_dev_addr_t;
typedef bit unsigned [SLOW_CONTROL_MAX_REG_ADDR_WIDTH-1:0]  slow_control_reg_addr_t;
typedef bit unsigned [SLOW_CONTROL_MAX_DATA_WIDTH-1:0]      slow_control_data_t;

typedef enum {
    SLOW_CONTROL_REQ,
    SLOW_CONTROL_RSP
} slow_control_req_rsp_t;
