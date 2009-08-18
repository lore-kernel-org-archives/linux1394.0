Message-Id: <8C03A730-CF02-4488-BAFA-627302E7FE61@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
In-Reply-To: <258806B4-4EDF-442B-9C14-A215FE1B1B1A@mhlabs.com>
Mime-Version: 1.0 (Apple Message framework v936)
Subject: Re: SPB2 Issue (cont.)
Date: Tue, 18 Aug 2009 15:32:36 -0400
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
	<258806B4-4EDF-442B-9C14-A215FE1B1B1A@mhlabs.com>
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>


On Aug 11, 2009, at 2:16 PM, B.J. Buchalter wrote:

> So -- I am now looking harder at the HW.
>
> Thanks for your help with this -- if I find anything that is generally
> applicable, I'll report back.

Just to close this discussion, it turns out the problem that I  
encountered was, in fact, hardware. The embedded board that I was  
using did not have an in spec PCI slot, and incorrectly left the  
ACK64# and REQ64# lines floating, so the TI OCHI occasionally used 64- 
bit transactions on the bus, causing the DMA to get corrupted and  
leading to the intermittent behavior I was seeing.

Thanks for the help and sorry for the noise.

Best regards,

B.J. Buchalter
	





