From: Martin Drab <drab@kepler.fjfi.cvut.cz>
Subject: Re: ViPower VP-9009 FireWire to IDE cable recognition error (fwd)
Message-ID: <Pine.LNX.4.60.0511130103350.29430@kepler.fjfi.cvut.cz>
MIME-Version: 1.0
Content-Type: MULTIPART/Mixed; BOUNDARY=------------080408090806010609040205
Content-ID: <Pine.LNX.4.60.0511130103351.29430@kepler.fjfi.cvut.cz>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 12 16:06:00 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--------------080408090806010609040205
Content-Type: TEXT/PLAIN; CHARSET=ISO-8859-1; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-ID: <Pine.LNX.4.60.0511130103352.29430@kepler.fjfi.cvut.cz>

This patch from Dave works.

Martin

---------- Forwarded message ----------
Date: Sat, 12 Nov 2005 09:52:43 +0100
From: "[ISO-8859-1] David M=FCller" <dave.mueller@gmx.ch>
To: Martin Drab <drab@kepler.fjfi.cvut.cz>
Subject: Re: ViPower VP-9009 FireWire to IDE cable recognition error

Hello

Martin Drab wrote:

> --- lspci -vvv; lspci -vn -------------------------
> 02:00.4 FireWire (IEEE 1394): ALi Corporation M5253 P1394 OHCI 1.1 Contro=
ller (prog-if 10 [OHCI])
>         Subsystem: ALi Corporation M5253 P1394 OHCI 1.1 Controller

Could you please give the attached patch a try?

Dave

--------------080408090806010609040205
Content-Type: APPLICATION/X-BZIP2; NAME="ohci1394_ali_m5272.patch.bz2"
Content-Transfer-Encoding: BASE64
Content-ID: <Pine.LNX.4.60.0511130103353.29430@kepler.fjfi.cvut.cz>
Content-Description: 
Content-Disposition: INLINE; FILENAME="ohci1394_ali_m5272.patch.bz2"

QlpoOTFBWSZTWR1J9VkAAF/fgEYwYX//+39n2wCv5//qMAF6gAhTU09TQaYQ2oyaZMjEGQGQ
000BhDmjJiYAJiMCNMCDEYJkwCMEkhE2ppiGgp6J6npqPU3pJ6mg9J6ZDRBsJHqS6tg8Txnv
GThJUIgFTDzu73HMzHxa7tmeTnAcQUwHAQBSEiQKBmuuGEWgR9ZbNZjFRXwqAuqeURPLF1dn
ykyYd1e5FI0V6nimMJvSkvjfMsOZHlEajJpLhE65rJziSGgAmGSjhKTsGhINgPq41GAjSsbA
6aV/ybGZTYlEmYtGouUQoJGUqQ47Uigq73ESUlLxdcOI5Eh9rFazJdZgKg0js3odixbUvEh4
QPTdu4hvStj0pJhx4EB/l0JRsuyJW/YNHFmcoRmKv2/X9Eoat6XDQUeqDiuR/an/gt622Jaw
tnQl3ZNmIKVMDzgG1fwLYwH6B1xLKg8ixKe8g0lysvbq+AchyDCUlQX+ae8zl5K4S5cpyXwM
Ctc1OGNkq0neyU5AvFlZKQDMX0oBBdRIUyDs6WE3AVgYzJ/xdyRThQkB1J9VkA==
--------------080408090806010609040205--



