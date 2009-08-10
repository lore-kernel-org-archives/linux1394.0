Message-Id: <E73EDC8F-0AEB-4D88-9EC6-D8491B56057D@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4A7FD1A4.2030806@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v935.3)
Subject: Re: SPB2 Issue (cont.) was :Re: New Stack or Old Stack on PPC
Date: Mon, 10 Aug 2009 13:21:15 -0400
References: <5E83C7A2-A17E-4B03-A794-89210C2FC652@mhlabs.com>
	<20090805125345.GZ10404@ltw.loris.tv>
	<4A79C87F.5060303@s5r6.in-berlin.de>
	<708B1845-B945-43E1-A6EF-A20373AA8B71@mhlabs.com>
	<C9125482-50F8-48A6-962A-25D49F64AC04@mhlabs.com>
	<4A7F3078.6060900@s5r6.in-berlin.de>
	<494F15B0-9334-4F30-9B41-891D92570649@mhlabs.com>
	<F6FC9B99-9EB0-46A0-902B-64D211B9626A@mhlabs.com>
	<4A7F557D.5010105@s5r6.in-berlin.de>
	<55A05357-9EE5-46A0-8E29-208A718C3144@mhlabs.com>
	<4A7FCD92.6050801@s5r6.in-berlin.de>
	<4A7FD01D.7080905@s5r6.in-berlin.de>
	<4A7FD1A4.2030806@s5r6.in-berlin.de>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Aug 10, 2009, at 3:52 AM, Stefan Richter wrote:

> Stefan Richter wrote:
>>> What if the controller's AR DMA takes longer to hit system memory  
>>> than the controller is let to believe by the board?
>> Please add an mdelay(10); at the beginning of the AR-req tasklet  
>> and see what happens.
>
> PS:  Or perhaps the timing difference was just coincidence.  If the  
> test with mdelay doesn't help, could you add logging to the AR-req  
> tasklet conditionally when a packet spills over from one descriptor  
> to the next? (If you aren't sure how to check for this, I could have  
> a look.)

I'll try the mdelay, and I have read through the code enough to  
understand what you are asking for, so I can add extra logging to the  
tasklet.

I'll let you know what I find.

Best regards,

B.J. Buchalter
	





