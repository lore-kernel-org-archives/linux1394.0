Message-ID: <4D74ABE3.2020508@alunos.isel.ipl.pt>
Date: Mon, 07 Mar 2011 09:56:51 +0000
From: =?UTF-8?B?QWxhbmV5IETDs3JpYQ==?= <27978@alunos.isel.ipl.pt>
MIME-Version: 1.0
Subject: Re: mLan
References: <4D47F3BE.9040807@alunos.isel.ipl.pt>	<20110201122456.GJ15327@ltw.loris.tv>	<4D481648.7060402@alunos.isel.ipl.pt>	<4D481866.3090903@ladisch.de>	<4D48900A.1010602@alunos.isel.ipl.pt>	<loom.20110304T094745-117@post.gmane.org>
	<4D70E2F9.5090505@ladisch.de>
In-Reply-To: <4D70E2F9.5090505@ladisch.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 03/04/2011 01:02 PM, Clemens Ladisch wrote:
> Alaney Dória wrote:
>> ... any device with mLan protocol which would like to make it work on
>> Linux with FFADO?
> mLan has two parts, the streaming protocol, and the connection
> management.
>
> The streaming protocol is defined in the IEC 16883-6 and AMDTP
> standards, is used by many other devices, and is implemented by FFADO.
>
> The connection management part of mLan is secret.  To allow better
> interoperability, Yamaha created a standard called OGT (Open Generic
> Transporter) that defines even better connection management.  However,
> the only difference between old mLan and OGT is that mLan was never
> intended to be open, so it was kept a secret, while OGT was intended
> to be open, so it was kept a secret.  (So far, nobody has managed to
> get an explanation out of Yamaha for the last part.)
I have the last part, actually both I already started to implement it in 
generic way
but stopped  a while because I'm busy till next week. till now I'm able 
to detect de device
read the configRom. Still don't know if is the best design but in short 
time I will send to share
with all and get some feedback.

Regards
Alaney
>
> Regards,
> Clemens
>
> ------------------------------------------------------------------------------
> What You Don't Know About Data Connectivity CAN Hurt You
> This paper provides an overview of data connectivity, details
> its effect on application quality, and explores various alternative
> solutions. http://p.sf.net/sfu/progress-d2d
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel




