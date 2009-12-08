Message-ID: <4B1EBDFA.1070001@alunos.isel.ipl.pt>
Date: Tue, 08 Dec 2009 20:58:34 +0000
From: =?ISO-8859-1?Q?Alaney_D=F3ria?= <27978@alunos.isel.ipl.pt>
MIME-Version: 1.0
Subject: Re: VIA 6308 chipset
References: <4B1D61E9.10900@alunos.isel.ipl.pt>	<4B1E0F05.9010703@s5r6.in-berlin.de>	<3419DB4C17EC2CB923908CF5@[10.0.0.199]>
	<4B1EAD87.1020608@s5r6.in-berlin.de>
In-Reply-To: <4B1EAD87.1020608@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> Kenneth Porter wrote:
>   
>> --On Tuesday, December 08, 2009 9:32 AM +0100 Stefan Richter 
>> <stefanr@s5r6.in-berlin.de> wrote:
>>
>>     
>>> It is an OHCI chip, hence it works --- does it not?
>>>       
>> Don't many implementations have bugs, that affect different applications?
>>     
>
> Your comment is valid.  But at this point, I expect the range of
> remaining _unknown_ chip quirks to be vanishingly small.  There are also
> a few chips with known quirks but as yet incomplete or missing
> workarounds, but VIA chips are not among them.
>
>   
>> Of course, the OP didn't say what he meant by "works".
>>     
>
> Which is why I chose to remain vague and ask a question myself. :-)
>
>   
>> I'm reminded of the thread titled "Another broken OHCI 1.1 chip. Remove 
>> dual buffer code from firewire-ohci?".
>>     
>
> Dual buffer is a special case because this is a feature which obviously
> no major OS ever used and therefore was at best loosely tested by chip
> engineers.  Hence I'm going to take care RSN that Linux won't use it
> either, or at least never use it per default.
>
> BTW, dual buffer worked fine on VIA VT6307 to the extent to which I
> tested it, therefore it very probably also works on VT6308.
>   
Well the main thing is that I will need to use it with ffado, where I 
working to give ogt support on ffado.



