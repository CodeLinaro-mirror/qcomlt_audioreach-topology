include(`audioreach/audioreach.m4')
include(`audioreach/stream-subgraph.m4')
include(`audioreach/stream-pp-subgraph.m4')
include(`audioreach/device-subgraph.m4')
include(`audioreach/device-pp-subgraph.m4')
include(`util/route.m4')
include(`util/mixer.m4')
include(`audioreach/tokens.m4')
#
# Stream SubGraph  for PCM Playback
# 
#  _____________________________________________________
# |               Sub Graph 1                    	|
# | [WR_SH] -> [PCM DEC] -> [PCM CONV] -> [VOL]->[LOG]  |- Kcontrol
# |_____________________________________________________|
#
#
dnl STREAM_SG_PCM_ADD(stream, stream-dai-id, stream-index, 
dnl 	format, min-rate, max-rate, min-channels, max-channels,
dnl	sg-iid-start, cont-iid-start, mod-iid-start)
STREAM_SG_PCM_ADD(audioreach/subgraph-stream-vol-playback.m4, FRONTEND_DAI_MULTIMEDIA1,
	`S16_LE', 48000, 48000, 2, 2,
	0x00004001, 0x00004001, 0x00006001)
dnl
STREAM_SG_PCM_ADD(audioreach/subgraph-stream-vol-playback.m4, FRONTEND_DAI_MULTIMEDIA2,
	`S16_LE', 48000, 48000, 2, 2,
	0x00004002, 0x00004002, 0x00006010)

#
# Stream Post Processing SubGraphs
# 
#         ___________________
#        |   Sub Graph 2     |
# Mixer -| [MFC] -> [LOG]    |
#        |___________________|

STREAM_PP_SG_ADD(audioreach/subgraph-stream-test-pp-playback.m4, `STREAM_PP0', STREAM_PP0,
	`S16_LE', 48000, 48000, 2, 2,
	0x00004100, 0x00004100, 0x00006100)

STREAM_PP_PLAYBACK_MIXER(STREAM_PP0, ``STREAM_PP0'', ``MultiMedia1'', ``MultiMedia2'')
STREAM_DEVICE_PLAYBACK_ROUTE(STREAM_PP0, ``STREAM_PP0 Audio Mixer'', ``MultiMedia1, stream1.logger1'', ``MultiMedia2, stream2.logger1'')


STREAM_PP_SG_ADD(audioreach/subgraph-stream-test-pp-playback.m4, `STREAM_PP1', STREAM_PP1,
	`S16_LE', 48000, 48000, 2, 2,
	0x00004100, 0x00004100, 0x00006100)

STREAM_PP_PLAYBACK_MIXER(STREAM_PP1, ``STREAM_PP1'', ``MultiMedia1'', ``MultiMedia2'')
STREAM_DEVICE_PLAYBACK_ROUTE(STREAM_PP1, ``STREAM_PP1 Audio Mixer'', ``MultiMedia1, stream1.logger1'', ``MultiMedia2, stream2.logger1'')

#
# Device Pre Processing SubGraph
# 
#         ___________________
#        |   Sub Graph 3     |
# Mixer -| [LOG]             |
#        |___________________|
#

DEVICE_PP_SG_ADD(audioreach/subgraph-device-test-pp-playback.m4, `DEVICE_PP0', DEVICE_PP0,
	`S16_LE', 48000, 48000, 2, 2,	
	LPAIF_INTF_TYPE_WSA, CODEC_INTF_IDX_RX0, 0, DATA_FORMAT_FIXED_POINT,
	0x00004100, 0x00004100, 0x00006200)
DEVICE_PP_PLAYBACK_MIXER(DEVICE_PP0, ``DEVICE_PP0'', ``STREAM_PP0'', ``STREAM_PP1'')
STREAM_DEVICE_PLAYBACK_ROUTE(DEVICE_PP0, ``DEVICE_PP0 Audio Mixer'', ``STREAM_PP0, stream_pp500.logger1'', ``STREAM_PP1, stream_pp501.logger1'')


DEVICE_PP_SG_ADD(audioreach/subgraph-device-test-pp-playback.m4, `DEVICE_PP1', DEVICE_PP1,
	`S16_LE', 48000, 48000, 2, 2,	
	LPAIF_INTF_TYPE_WSA, CODEC_INTF_IDX_RX0, 0, DATA_FORMAT_FIXED_POINT,
	0x00004101, 0x00004101, 0x00006210)
DEVICE_PP_PLAYBACK_MIXER(DEVICE_PP1, ``DEVICE_PP1'', ``STREAM_PP0'', ``STREAM_PP1'')
STREAM_DEVICE_PLAYBACK_ROUTE(DEVICE_PP1, ``DEVICE_PP1 Audio Mixer'', ``STREAM_PP0, stream_pp500.logger1'', ``STREAM_PP1, stream_pp501.logger1'')


#
# Device SubGraph  for WSA RX0 Backend
# 
#         ___________________
#        |   Sub Graph 2     |
# Mixer -| [LOG] -> [WSA EP] |
#        |___________________|
#
dnl DEVICE_SG_ADD(stream, stream-dai-id,
dnl 	format, min-rate, max-rate, min-channels, max-channels,
dnl	interface-type, interface-index, sd-line-idx, data-format,
dnl	sg-iid-start, cont-iid-start, mod-iid-start
dnl
DEVICE_SG_ADD(audioreach/subgraph-device-codec-dma-playback.m4, `WSA_CODEC_DMA_RX_0', WSA_CODEC_DMA_RX_0,
	`S16_LE', 48000, 48000, 2, 2,	
	LPAIF_INTF_TYPE_WSA, CODEC_INTF_IDX_RX0, 0, DATA_FORMAT_FIXED_POINT,
	0x00004004, 0x00004004, 0x00006040)
dnl
DEVICE_SG_ADD(audioreach/subgraph-device-i2s-playback.m4, `Tertiary', TERTIARY_MI2S_RX,
	`S16_LE', 48000, 48000, 2, 2,	
	LPAIF_INTF_TYPE_LPAIF, I2S_INTF_TYPE_TERTIARY, SD_LINE_IDX_I2S_SD0, DATA_FORMAT_FIXED_POINT,
	0x00004005, 0x00004005, 0x00006050, `TERTIARY_MI2S_RX')
dnl
STREAM_DEVICE_PLAYBACK_MIXER(WSA_CODEC_DMA_RX_0, ``WSA_CODEC_DMA_RX_0'', ``DEVICE_PP0'', ``DEVICE_PP1'')
STREAM_DEVICE_PLAYBACK_MIXER(TERTIARY_MI2S_RX, ``TERTIARY_MI2S_RX'', ``DEVICE_PP0'', ``DEVICE_PP1'')
dnl
STREAM_DEVICE_PLAYBACK_ROUTE(WSA_CODEC_DMA_RX_0, ``WSA_CODEC_DMA_RX_0 Audio Mixer'', ``DEVICE_PP0, device_pp600.logger1'', ``DEVICE_PP1, device_pp601.logger1'')
STREAM_DEVICE_PLAYBACK_ROUTE(TERTIARY_MI2S_RX, ``TERTIARY_MI2S_RX Audio Mixer'', ``DEVICE_PP0, device_pp600.logger1'', ``DEVICE_PP1, device_pp601.logger1'')

