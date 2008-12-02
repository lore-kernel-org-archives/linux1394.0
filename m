Message-ID: <4934EDCD.1050503@s5r6.in-berlin.de>
Date: Tue, 02 Dec 2008 09:11:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ISO channel allocation in libraw1394 with Juju
References: <20081202010802.GK2348@ltw.loris.tv>
In-Reply-To: <20081202010802.GK2348@ltw.loris.tv>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Knoth <adi@drcomp.erfurt.thur.de>
Cc: linux1394-devel@lists.sourceforge.net

Adrian Knoth wrote:
[libraw1394 raw1394_channel_modify]
> On the old stack, three subsequent calls to this function deliver the
> ISO channels 0, 1 and 2. Running on the new stack, the first two calls
> give 0 and 1, but the third call presents 0 again.
> 
> In other words, the raw1394_channel_modify succeeds for channel 0, then
> fails (thus giving iso channel 1) and then succeeds again.
> 
> Is this a bug in the fw layer of libraw1394 or is it intended behaviour?

That would be a bug, unless channel 1 was really already allocated at
the IRM.  If you switch on AT/AR event logging of firewire-ohci, you see
the register contents in the payloads of quadlet read responses and lock
responses.  Look at transactions to address fffff0000224.

I don't see what's wrong with fw_channel_modify() at the moment, but it
does seem bogus:  I don't believe it works for channel > 31.

Anyway, check what happens if you replace

	if (handle->is_fw)
		return fw_channel_modify(handle, channel, mode);
	else
		return ieee1394_channel_modify(handle, channel, mode);

by
	return ieee1394_channel_modify(handle, channel, mode);

in libraw1394/src/dispatch.c.  These are highlevel functions which
should work fully independently of the active kernel backend.

Some unrelated observations:
  - raw1394.h::raw1394_channel_modify's documentation comment is wrong.
  - raw1394_channel_modify could be optimized by following the
    procedure described in IEEE 1394a:  Don't do the initial read
    transaction; do only one or if necessary two lock transactions.
-- 
Stefan Richter
-=====-==--- ==-- ---=-
http://arcgraph.de/sr/



