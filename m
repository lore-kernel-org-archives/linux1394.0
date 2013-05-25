Message-ID: <51A0A897.4060705@hurleysoftware.com>
Date: Sat, 25 May 2013 08:03:35 -0400
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) does not
	return
References: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
	<519BA6AC.1080600@hurleysoftware.com>
	<20130521231847.GA6985@mtj.dyndns.org>
	<20130522094840.472b263e@stein>
	<51145028d1c880d68e0a88d863faa71c@gatzka.org>
	<20130522145808.1ec7bea7@stein>
	<b41fcb8e7f7deafe8f8f4c708daf81d4@gatzka.org>
	<519CC676.2010905@hurleysoftware.com>
	<dfd19a9e21dd71a7a55c4d8eff021d80@gatzka.org>
In-Reply-To: <dfd19a9e21dd71a7a55c4d8eff021d80@gatzka.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On 05/22/2013 02:39 PM, Stephan Gatzka wrote:
> I took LKML and Tejun off list because I think we can manage the rest ourselves.
>
> So, how to proceed on the workqueue topic? I know the bus_reset_work() stuff fairly well but not the "upper" layer works like bm_work.

I reviewed the bm_work and br_work work items.

Both depend on fw transactions but neither prevent the other work items
from making forward progress. IOW, just the two workqueues should be
sufficient.

Regards,
Peter Hurley



