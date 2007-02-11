Message-ID: <45CF2B1F.1040308@s5r6.in-berlin.de>
Date: Sun, 11 Feb 2007 15:41:35 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [libraw1394 PATCH update] cycle timer read extension for
	libraw1394
References: <45BA5CFD.6070900@joow.be> <45BB27AF.7030007@s5r6.in-berlin.de>
	<45BB2D67.7030608@joow.be> <45BB4A33.4070206@s5r6.in-berlin.de>
	<tkrat.e06f68103e99e517@s5r6.in-berlin.de>
	<45C4DC97.3050101@s5r6.in-berlin.de> <45C4EDF9.7050804@joow.be>
	<tkrat.3d8a1eb382fd87d0@s5r6.in-berlin.de>
	<45CF28B2.1040300@joow.be>
In-Reply-To: <45CF28B2.1040300@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

> Stefan Richter wrote:
>> +/**
>> + * raw1394_get_cycle_timer - get the current value of the cycle timer
>> + * @handle: libraw1394 handle
>> + * @cycle_timer: buffer for Isochronous Cycle Timer, 32 bit wide
>> + * @local_time: buffer for local system time in microseconds since Epoch, 64 bit
>> + *
>> + * Format of the cycle timer register, from MSB to LSB: 7 bits cycleSeconds
>> + * (seconds, or number of cycleCount rollovers), 13 bits cycleCount (isochronous
>> + * cycles, or cycleOffset rollovers), 12 bits cycleOffset (24.576 MHz clock
>> + * ticks, not provided on some hardware). The union of cycleSeconds and
>> + * cycleCount is the current cycle number. The nominal duration of a cycle is
>> + * 125 microseconds.
>> + *
>> + * Returns: the error code of the ioctl, or 0 if successful.
>> + **/
>> +int raw1394_read_cycle_timer(raw1394handle_t handle,
>> +                             u_int32_t *cycle_timer, u_int64_t *local_time);

Grr, writing all this I accidently deleted:

+ * Simultaneously reads the cycle timer register together with the
system clock.
-- 
Stefan Richter
-=====-=-=== --=- -=-==
http://arcgraph.de/sr/



