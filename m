Message-ID: <465EF540.3090900@joow.be>
Date: Thu, 31 May 2007 18:18:08 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: Disabing cycle master on OHCI adapters
References: <465E7407.8010009@joow.be>
	<59ad55d30705310651l200263a5o755c538be60a0bb1@mail.gmail.com>
	<465EEC10.9030001@monom.org>
In-Reply-To: <465EEC10.9030001@monom.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@monom.org>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

Daniel Wagner wrote:
>> if you can get this for the devices you have, that would be
>> interesting (it's the first 5 quadlets in the config rom).  I have a
>> FireWire Solo here and a couple of OXFW970 based devices, I'll take a
>> look at their bus info blocks.
> 
> I'm pretty sure that all BeBoB devices (such as the FireWire Solo) will 
> report a cycle clock accuracy of 100. For example the Edirol FA66 reports:
> 
> wagi@newton:~/src/libffado/src$ ./bridgeco-downloader 1 display
> Config ROM
>         Current Node Id:        1
>         GUID:                   0x0040ab0000c30509
>         Vendor Name:            EDIROL
>         Model Name:             EDIROL FA-66
>         Node Vendor ID:         0x0040ab
>         Model Id:               0x00010049
>         Unit Specifier ID:      0x00a02d
>         Unit version:           0x00010001
>         ISO resource manager:   1
>         Cycle master capable:   1
>         Bus manager capable:    1
>         Cycle clock accuracy:   100
>         Max rec:                7 (max asy payload: 256 bytes)
> 

The bridgeco-downloader output for a few bebob based devices can be 
found here:

http://subversion.ffado.org/index.fcgi/wiki/AvcModels

They all report a value of 100.

Pieter



