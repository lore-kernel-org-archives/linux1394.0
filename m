Message-ID: <429013B6.3010505@torque.net>
From: Douglas Gilbert <dougg@torque.net>
Reply-To: dougg@torque.net
MIME-Version: 1.0
Subject: Re: TYPE_RBC cache fixes (sbp2.c affected)
References: <20050516015955.GL1150@parcelfarce.linux.theplanet.co.uk>	 <1116687698.4999.3.camel@mulgrave> <428F55F1.3090006@pobox.com>	 <1116691256.4999.16.camel@mulgrave>	 <20050521162220.GU29811@parcelfarce.linux.theplanet.co.uk> <1116699144.4999.37.camel@mulgrave> <428FB0FA.7040302@torque.net>
In-Reply-To: <428FB0FA.7040302@torque.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 21 22:08:53 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dougg@torque.net
Cc: James Bottomley <James.Bottomley@SteelEye.com>, Al Viro <viro@parcelfarce.linux.theplanet.co.uk>, Jeff Garzik <jgarzik@pobox.com>, SCSI Mailing List <linux-scsi@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

Douglas Gilbert wrote:
> James Bottomley wrote:
> 
>> On Sat, 2005-05-21 at 17:22 +0100, Al Viro wrote:
>>
>>> Tell that to firmware authors, why don't you?
>>
>>
>>
>> I do ... but they don't listen ...
>>  
>>
>>>> Does anyone actually have one of these RBC devices and does it reject
>>>> the six byte mode sense commands?
>>>
>>>
>>> Yes, will check and do not expect the results to apply to other 
>>> devices...
>>
>>
>>
>> Thanks ... I'd be surprised if the entire class of RBC devices simply
>> ignored the standard; I wouldn't be surprised to find one or two that
>> are out of spec.
>>
>> James
> 
> James,
> Perhaps __scsi_mode_sense() could do a simple sanity
> check: for any valid mode page [after the header and
> block descriptor(s) are stepped over]:
>      ((mpage[0] & 3f) == page_num)
> 
> If a response fails that test, we don't believe it.

A bit more accurate sanity check:
     if ((page_num > 0) && (page_num < 0x3f) &&
         ((mpage[0] & 3f) == page_num))
	// page looks ok (even if subpage_num was 0xff)
     else
	// nah

Mode page number 0 is the unit attention vendor specific
page which is not necessarily in "mode page format".
The vendor that I know does use it, does at least follow
mode page format.
A requested page_num of 0x3f and a requested subpage_num
of 0xff are wildcards.

Doug Gilbert




