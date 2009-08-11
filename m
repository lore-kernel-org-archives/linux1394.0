Message-Id: <258806B4-4EDF-442B-9C14-A215FE1B1B1A@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <4A8076BE.6010800@s5r6.in-berlin.de>
Mime-Version: 1.0 (Apple Message framework v935.3)
Subject: Re: SPB2 Issue (cont.) was :Re: New Stack or Old Stack on PPC
Date: Tue, 11 Aug 2009 14:16:21 -0400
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
	<763657E4-1AFD-467A-972E-83F8F035482F@mhlabs.com>
	<4A8076BE.6010800@s5r6.in-berlin.de>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


On Aug 10, 2009, at 3:36 PM, Stefan Richter wrote:

> B.J. Buchalter wrote:
>> This is really, really odd. It sort of looks like a HW problem, but  
>> it also does point out a potential problem in the stack that if  
>> there is a HW error, there is no recovery.
>
> Once garbage was received into the AR DMA buffer, the drivers will  
> have a really hard time to recover, that's a given.  The only  
> realistic chance is that a good packet comes along again eventually.
>
>> It sort of looks like a PCI burst was interrupted. But I am not  
>> sure how I would "fix" this. Is this just indicative of broken HW?
>
> But why does ohci1394 not show any sign of this?

Hmm. Perhaps it does; it looks like I was "lucky" the first few times  
I tried ohci1394. I was able to get (apparently) the same failure with  
ohci1394 (not 100% sure, because I did not log the packets in  
ohci1394, but the behavior is pretty much the same).

So -- I am now looking harder at the HW.

Thanks for your help with this -- if I find anything that is generally  
applicable, I'll report back.

Best regards,

B.J. Buchalter
	





