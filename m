MIME-Version: 1.0
Date: Wed, 22 May 2013 20:39:07 +0200
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: function call =?UTF-8?Q?fw=5Fiso=5Fresource=5Fmange=28=2E=2E?=
	=?UTF-8?Q?=29=20=28core-iso=2Ec=29=20does=20not=20return?=
In-Reply-To: <519CC676.2010905@hurleysoftware.com>
References: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
	<519BA6AC.1080600@hurleysoftware.com>
	<20130521231847.GA6985@mtj.dyndns.org>
	<20130522094840.472b263e@stein>
	<51145028d1c880d68e0a88d863faa71c@gatzka.org>
	<20130522145808.1ec7bea7@stein>
	<b41fcb8e7f7deafe8f8f4c708daf81d4@gatzka.org>
	<519CC676.2010905@hurleysoftware.com>
Message-ID: <dfd19a9e21dd71a7a55c4d8eff021d80@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

I took LKML and Tejun off list because I think we can manage the rest 
ourselves.

So, how to proceed on the workqueue topic? I know the bus_reset_work() 
stuff fairly well but not the "upper" layer works like bm_work.

I could write a small patch that puts bus_reset_work() into it's own 
workqueue. That's very easy to do but I don't know if there are more 
lock dependencies between the other worklets. Any comments on this?

Regards,

Stephan



