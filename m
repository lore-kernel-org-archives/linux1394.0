Message-ID: <47D4F17D.6050702@php-site.de>
Date: Mon, 10 Mar 2008 09:29:49 +0100
From: =?ISO-8859-1?Q?Matthias_H=E4nel?= <matthias@php-site.de>
MIME-Version: 1.0
Subject: Re: optic fiber repeaters support status
References: <20080309220225.GA3411@netgate.macqel>	<47D460BB.8050705@php-site.de>	<20080309221944.GA3863@netgate.macqel>
	<47D466A5.9000804@s5r6.in-berlin.de>
In-Reply-To: <47D466A5.9000804@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Philippe De Muyter <phdm@localhost>

Stefan Richter schrieb:
> Philippe De Muyter wrote:
>   
>> On Sun, Mar 09, 2008 at 11:12:11PM +0100, Matthias Hänel wrote:
>>     
>>> You probably need to adapt the arbitration gap count.
>>> It's actually not implemented by libdc or libraw... You will have to write 
>>> by raw1394_write some value
>>> acording to the IEEE standard.
>>>       
>> When and where ? :)
>>     
>
> The ieee1394 drivers don't change the default (and maximum = safest) gap 
> count of 63, hence there should be no problem.
>
> Except if the camera itself implements bus manager and sets the gap 
> count based on a table.  That would be wrong if 1394b repeaters are 
> present, because the 1394a table is not suitable for the large repeater 
> delays of most or all 1394b PHYs.
>
> Philippe, does the camera act as bus manager?
>
> If yes, try
> # echo p 0x003f0000 | firecontrol
>
> This should set the gap count back to 63.
>
>   
Yes, 63 is the maximum and it should be ok if you don't need high 
performance on asynchronous transfer.

@Phillipe: You wrote you are using a 1394b repeater. Actually, the 
repeater must support 1394a arbitration
as well otherwise it is not compliant. Do you know the chipset of the 
repeater? I know tsb43 and tsb81 from TI
are working properly. When it comes to isochronous transfer there may be 
another problem in your whole system.
Many fiberoptic transceivers are not able to run at S400 or even S800. 
They just run at S100. You should just try
one run with S100 to make sure this works properly. It's pretty easy to 
setup with coriander (keep in mind the
maximum bandwith of 1023 Byte).

regards
Matthias




