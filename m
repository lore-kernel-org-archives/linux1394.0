Message-ID: <404B3AD8.5040503@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
References: <20040301041558.GJ1078@phunnypharm.org> <40438FC3.60009@bitplanet.net> <20040301201152.GD1078@phunnypharm.org> <40439D45.1040900@bitplanet.net> <20040301202646.GG1078@phunnypharm.org> <404A1C27.6060401@bitplanet.net> <1078633886.2625.62.camel@kino.dennedy.org> <404B1458.8070807@bitplanet.net> <20040307081113.A20437@morpheus>
In-Reply-To: <20040307081113.A20437@morpheus>
Content-Type: multipart/mixed;
 boundary="------------000307070802060809010909"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  7 07:25:00 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------000307070802060809010909
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Dan Maas wrote:
>> The packetizer is initialized with rate (data blocks per second), 
>> dbs and syt_interval.  For PAL dv, where you have 25fps and 300 
>> packets per frame you get rate = 25 * 300, dbs = 120 and 
>> syt_interval = 300 (only the first packet is timestamped).
> 
> Only thing I would watch out for is having a non-integral number of 
> packets per second. You are of course aware of this with the 
> numerator/denominator algorithm in AMDTP. I recommend having a 
> generic numerator/denominator packet generator for all IEC 61883 
> sources.

The fraction logic can handle a non-integral number of data blocks per
second, but currently you can only initialize it to an integral number. 
  It's just a matter of changing the init parameters.  The packetizer 
should be general enough to handle all the IEC61883 subformats, but 
we'll probably have to tweak it some as we go along.

> DV is simple. MPEG-2 is a little harder because the packet 
> transmission rate can vary over time. The decision of how much MPEG-2
>  data to transmit each iso cycle  depends on timestamps within the 
> MPEG-2 data stream. (consult the mpeg1394 code I posted to this list
>  last year for details)
 >
> I like to think of isochronous transmission being a "pull" process 
> where the library says to your application, "give me the next XXX 
> packets to be transmitted (or 'here are the next XXX packets 
> received')." The iso callbacks in raw1394 say "give me the next XXX 
> iso packets." I see the role of iec61883 as a "filter" between 
> raw1394 and the application, so that instead of getting requests for 
> iso packets, your application gets requests for DV blocks or AMDTP 
> samples or MPEG-2 TS packets.

This is good news, it's basically how I designed it: you provide a
raw1394handle_t to the library and it takes over the iso xmit callback
and you should then provide a format specific callback.  The library
works as a filter between ieee1394 iso packet format on the one side and
a generic data format.  See the attached amdtp example.

> (however it has become apparent from our experience with DV that it 
> is desirable to also offer a manual queueing method, where the 
> application can proactively fill a buffer which the 1394 system 
> drains, in addition to a "pull" callback)

I think this should be relatively easy to do also, as we already have 
the raw1394_iso_xmit_write() function.

>> I did mean to release this under LGPL, but the autotools defaulted 
>> to GPL2.  I can agree to GPL, but I too prefer LGPL.
> 
> You may use all of the code I have contributed here as either LGPL or
>  GPL.

Great, let's settle for LGPL then.

Kristian

--------------000307070802060809010909
Content-Type: text/x-csrc;
 name="test-amdtp.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="test-amdtp.c"

#include <stdlib.h>
#include <stdio.h>
#include "../src/iec61883.h"

int fill_packet(char *data, int nevents, void *callback_data)
{
  FILE *fp = (FILE *) callback_data;
  static int total_packets;
  int count;

  fread(data, 2 * 2, nevents, stdin);

  total_packets++;
  if ((total_packets & 0xfff) == 0) {
    printf("\r%10d packets", total_packets);
    fflush(stdout);
  }

  return 0;
}

int main(int argc, char *argv[])
{
  struct amdtp amdtp;
  raw1394handle_t handle;

  handle = raw1394_new_handle_on_port(0);
  if (handle == NULL)
    return;

  amdtp_init(&amdtp, handle, 44100, AMDTP_FORMAT_RAW,
	     IEC61883_MODE_BLOCKING, 2, fill_packet, stdin);

  amdtp_start_xmit(&amdtp, 0);

  while (1)
    raw1394_loop_iterate(handle);
}

--------------000307070802060809010909--



