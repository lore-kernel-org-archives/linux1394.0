Message-ID: <59ad55d30706010645t50e7b5b4w3d4213f05b6a01ea@mail.gmail.com>
Date: Fri, 1 Jun 2007 09:45:37 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: Disabing cycle master on OHCI adapters
In-Reply-To: <465EEC10.9030001@monom.org>
MIME-Version: 1.0
References: <465E7407.8010009@joow.be>
	<59ad55d30705310651l200263a5o755c538be60a0bb1@mail.gmail.com>
	<465EEC10.9030001@monom.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Wagner <wagi@monom.org>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

On 5/31/07, Daniel Wagner <wagi@monom.org> wrote:
> > if you can get this for the devices you have, that would be
> > interesting (it's the first 5 quadlets in the config rom).  I have a
> > FireWire Solo here and a couple of OXFW970 based devices, I'll take a
> > look at their bus info blocks.
>
> I'm pretty sure that all BeBoB devices (such as the FireWire Solo) will
> report a cycle clock accuracy of 100. For example the Edirol FA66 reports:

Hm, ok, as far as I understand, that means "worst possible".  My
OXFW970 devices turn out to not be CM capable at all.

Kristian



