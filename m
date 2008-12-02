Date: Tue, 2 Dec 2008 11:20:15 +0100
Subject: Re: ISO channel allocation in libraw1394 with Juju
Message-ID: <20081202102015.GM2348@ltw.loris.tv>
References: <20081202010802.GK2348@ltw.loris.tv>
	<4934EDCD.1050503@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4934EDCD.1050503@s5r6.in-berlin.de>
From: adi@drcomp.erfurt.thur.de (Adrian Knoth)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Dec 02, 2008 at 09:11:57AM +0100, Stefan Richter wrote:

> [libraw1394 raw1394_channel_modify]
> > On the old stack, three subsequent calls to this function deliver the
> > ISO channels 0, 1 and 2. Running on the new stack, the first two calls
> > give 0 and 1, but the third call presents 0 again.
> > 
> > Is this a bug in the fw layer of libraw1394 or is it intended behaviour?
> 
> That would be a bug, unless channel 1 was really already allocated at
> the IRM.
> 
> I don't see what's wrong with fw_channel_modify() at the moment, but it
> does seem bogus:  I don't believe it works for channel > 31.
> 
> Anyway, check what happens if you replace
> 
> 	if (handle->is_fw)
> 		return fw_channel_modify(handle, channel, mode);
> 	else
> 		return ieee1394_channel_modify(handle, channel, mode);
> 
> by
> 	return ieee1394_channel_modify(handle, channel, mode);

I've done this, output now looks pretty normal: also on Juju, the
channels are allocated as 0,1,2.

> in libraw1394/src/dispatch.c.  These are highlevel functions which
> should work fully independently of the active kernel backend.

I wonder if refactoring those into a common.c would be useful (instead
of fixing fw_channel_modify ;)


Cheerio

-- 
mail: adi@thur.de  	http://adi.thur.de	PGP/GPG: key via keyserver

Leute mit hotmail-Adresse nimmt hier und anderswo eh niemand ernst.
			(Felix von Leitner in de.alt.sysadmin.recovery)



