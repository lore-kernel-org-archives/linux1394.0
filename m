Message-ID: <47A0B4EF.3030903@macrosystem.de>
Date: Wed, 30 Jan 2008 18:33:35 +0100
From: Kai Hofmann <khofmann@macrosystem.de>
MIME-Version: 1.0
Subject: Bug in libiec61883_1.1.0, tsbuffer.c
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

while trying to transmit a ts/mpeg stream recorded from a Sony HDV Camcorder 
HDR-FX1E, using iec61883_mpeg2_xmit_start() with pid=0x134 for the PCR pid, I 
think I found a bug in tsbuffer.c:

static u8
ts_get_pid( struct mpeg2_ts *ts )
{
	return ( ( ts->ts_header[ 1 ] << 8 ) + ts->ts_header[ 2 ] ) & 0x1fff;
}

calculates the pid of a ts packet from two bytes in the ts header, but returns 
only an u8 value, therefore discarding the data from the upper byte of the pid 
and limiting the returned value to 0xff [that means to: (real_pid & 0xff) ].

Using "int" as return value instead of "u8" works and is consistent to the usage 
of ts_get_pid() e.g. in ts_has_pcr(): comparing "int pid" with the return value 
of ts_get_pid().


--- libiec61883-1.1.0.orig/src/tsbuffer.c	2004-12-20 03:30:44.000000000 +0000
+++ libiec61883-1.1.0/src/tsbuffer.c	2008-01-30 16:12:16.000000000 +0000
@@ -120,7 +120,7 @@
  	u8 data[ 176 ];
  };

-static u8
+static int
  ts_get_pid( struct mpeg2_ts *ts )
  {
  	return ( ( ts->ts_header[ 1 ] << 8 ) + ts->ts_header[ 2 ] ) & 0x1fff;


-- 
Kai Hofmann



