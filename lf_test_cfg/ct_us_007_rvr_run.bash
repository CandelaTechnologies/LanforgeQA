#!/bin/bash

# allow commands to be printed to the terminal
set -x

echo "Running RVR tests"
./lf_check.py \
--db_override ./tools/CT_US_007_RVR_PERF_2027.db \
--json_rig ./ct_rig_json/ct_us_007_rig.json \
--json_dut ./ct_dut_json/ct_TPLINK_CE22_10_Gbps_eth3.json \
--json_test \
./ct_tests_json/ct_us_007/ct_perf_rvr/ct_perf_rvr_6g_W2_W3_UDP_rx.json:ct_perf_rvr_6g_W2_W3_UDP_rx,\
./ct_tests_json/ct_us_007/ct_perf_rvr/ct_perf_rvr_6g_W2_W3_UDP_tx.json:ct_perf_rvr_6g_W2_W3_UDP_tx,\
./ct_tests_json/ct_us_007/ct_perf_rvr/ct_perf_rvr_6g_W2_W3_UDP_tx_rx.json:ct_perf_rvr_6g_W2_W3_UDP_tx_rx,\
./ct_tests_json/ct_us_007/ct_perf_rvr/ct_perf_rvr_5g_W1_W3_UDP_rx.json:ct_perf_rvr_5g_W1_W3_UDP_rx,\
./ct_tests_json/ct_us_007/ct_perf_rvr/ct_perf_rvr_5g_W1_W3_UDP_tx.json:ct_perf_rvr_5g_W1_W3_UDP_tx,\
./ct_tests_json/ct_us_007/ct_perf_rvr/ct_perf_rvr_5g_W1_W3_UDP_tx_rx.json:ct_perf_rvr_5g_W1_W3_UDP_tx_rx,\
./ct_tests_json/ct_us_007/ct_perf_rvr/ct_perf_rvr_2g_W0_W3_UDP_rx.json:ct_perf_rvr_2g_W0_W3_UDP_rx,\
./ct_tests_json/ct_us_007/ct_perf_rvr/ct_perf_rvr_2g_W0_W3_UDP_tx.json:ct_perf_rvr_2g_W0_W3_UDP_tx,\
./ct_tests_json/ct_us_007/ct_perf_rvr/ct_perf_rvr_2g_W0_W3_UDP_tx_rx.json:ct_perf_rvr_2g_W0_W3_UDP_tx_rx \
--path /home/lanforge/html-reports/ct_us_007 \
--log_level debug \
--production
