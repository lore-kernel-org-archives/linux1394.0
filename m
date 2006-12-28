Message-ID: <4594475E.9040408@s5r6.in-berlin.de>
Date: Thu, 28 Dec 2006 23:38:22 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: sbp2: pass REQUEST_SENSE through to the target
References: <tkrat.9e24970727f8c664@s5r6.in-berlin.de>
	<45942759.8080804@torque.net>
In-Reply-To: <45942759.8080804@torque.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dougg@torque.net
Cc: linux1394-devel@lists.sourceforge.net, linux-scsi@vger.kernel.org

Douglas Gilbert wrote:
> Stefan Richter wrote:
>> Delete some incorrect code, left over from the initial driver submission
>> in March 2001.
>>
>> SBP-2 targets should provide sense data via the SBP-2 status block
>> (autosense).  We have to pass the REQUEST_SENSE command through to
>> targets which don't implement autosense, if there are any.
> 
> Umm, REQUEST SENSE has several other useful capabilities.
[...]

Well, my patch description might be misleading as REQUEST SENSE is now
going through sbp2 regardless of device capabilities. I'll chose a
better wording when pushing this upstream.
-- 
Stefan Richter
-=====-=-==- ==-- ===--
http://arcgraph.de/sr/



