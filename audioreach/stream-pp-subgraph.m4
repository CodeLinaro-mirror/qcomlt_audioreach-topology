dnl STREAM_PP_SG_PCM_ADD(stream, name, stream-dai-id,  
dnl 	format, min-rate, max-rate, min-channels, max-hcannels,
dnl	sg-iid-start, cont-iid-start, mod-iid-start)
define(`STREAM_PP_SG_ADD',
`undefine(`STREAM_PP_NAME') dnl'
`undefine(`PCM_DAI_ID') dnl'
`undefine(`PCM_FORMAT') dnl'
`undefine(`PCM_MIN_RATE') dnl'
`undefine(`PCM_MAX_RATE') dnl'
`undefine(`PCM_MIN_CHANNELS') dnl'
`undefine(`PCM_MAX_CHANNELS') dnl'
`undefine(`SG_IID_START') dnl'
`undefine(`CONT_IID_START') dnl'
`undefine(`MOD_IID_START') dnl'
`define(`STREAM_PP_NAME', ``$2'') dnl'
`define(`PCM_DAI_ID', `$3') dnl'
`define(`PCM_FORMAT', `$4') dnl'
`define(`PCM_MIN_RATE', `$5') dnl'
`define(`PCM_MAX_RATE', `$6') dnl'
`define(`PCM_MIN_CHANNELS', `$7') dnl'
`define(`PCM_MAX_CHANNELS', `$8') dnl'
`define(`SG_IID_START', `$9') dnl'
`define(`CONT_IID_START', `$10') dnl'
`define(`MOD_IID_START', `$11') dnl'
`define(`NAME_PREFIX', `stream_pp$3') dnl'
`include($1)') dnl

