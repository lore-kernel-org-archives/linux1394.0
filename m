Message-ID: <3EB23A37.6050401@oxsemi.com>
From: Paul Black <paul.black@oxsemi.com>
MIME-Version: 1.0
Subject: Re: isochronous bandwith
References: <XFMail.20030501145736.balazs.konya@quark.lu.se> <3EB159F6.3010409@gmx.de> <20030501171241.A10947@morpheus> <3EB1A05D.2050408@gmx.de>
In-Reply-To: <3EB1A05D.2050408@gmx.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  2 02:29:19 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Matthias Wenzel wrote:
> Good hint. Probably the easiest way to quickly check out the isoch 
> transfers in detail. Still I will have to blow up the specified 80% 
> bandwith to something close to 100% in the low-layer driver.

The 80% is in what the IRM is able to allocate. I don't think anything
enforces it.



> I want to use one single isoc transfer (transmit) only. Async disabled. 
> Sorry for confusion.

Other comments (correctly) mention about the "cycle start" overhead.
Without being absolutely certain of what you are trying to achieve,
would you be better off disabling the cycle master(s) and sending the
data using async stream packets?

-- 
Paul Black                        mailto:paul.black@oxsemi.com
Oxford Semiconductor Ltd          http://www.oxsemi.com
25 Milton Park, Abingdon,         Tel: +44 (0) 1235 824 909
Oxfordshire.    OX14 4SH          Fax: +44 (0) 1235 821 141





