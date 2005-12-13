Message-ID: <439F1E2E.6080908@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How can I get the number of ISO channels of a card?
References: <1134279591.2425.11.camel@localhost>	 <439C097A.6030403@s5r6.in-berlin.de> <1134300814.2425.29.camel@localhost>	 <439C13FA.8040401@s5r6.in-berlin.de> <1134308184.2425.60.camel@localhost>	 <439C4D48.8000702@s5r6.in-berlin.de> <1134394275.2345.49.camel@localhost>	 <439DCCBF.3000506@s5r6.in-berlin.de> <1134470525.4274.19.camel@localhost>
In-Reply-To: <1134470525.4274.19.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 13 11:19:04 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <damien@douxchamps.net>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Damien Douxchamps wrote:
> Given that everything does not seem to be ready in the 1394 kernel
> drivers and libraw1394, I will first implement in libdc1394 a "quick
> hack" that will already do the job better than a manual setting of the
> ISO channels. Once the function is defined it will be easy to upgrade it
> to do more complex stuff (e.g. take the speed map into account).

Note that libraw1394 1.2.0 contains two functions to help with 
isochronous resource management:

/**
  * raw1394_bandwidth_modify - allocate or release bandwidth
  * @handle: a libraw1394 handle
  * @bandwidth: IEEE 1394 Bandwidth Alloction Units
  * @mode: whether to allocate or free
  *
  * Communicates with the isochronous resource manager.
  *
  * Return:
  * -1 for failure, 0 for success
  **/
int
raw1394_bandwidth_modify (raw1394handle_t handle, unsigned int bandwidth,
	enum raw1394_modify_mode mode);

/**
  * raw1394_bandwidth_modify - allocate or release isochronous channel
Well, this ^ ^ ^ ^ ^  should read _channel_.
  * @handle: a libraw1394 handle
  * @channel: isochronous channel
  * @mode: whether to allocate or free
  *
  * Communicates with the isochronous resource manager.
  *
  * Return:
  * -1 for failure, 0 for success
  **/
int
raw1394_channel_modify (raw1394handle_t handle, unsigned int channel,
	enum raw1394_modify_mode mode);


"mode" can be RAW1394_MODIFY_ALLOC or RAW1394_MODIFY_FREE.
"bandwidth" takes a number as defined in IEEE 1394.

These functions are of course only part of what is required. You need to 
build a bus reset handler around them in order to play fair and not 
allocate resources earlier than 1000ms after a bus reset, and in order 
to reallocate resources within 1000ms after bus resets.
-- 
Stefan Richter
-=====-=-=-= ==-- -==-=
http://arcgraph.de/sr/



