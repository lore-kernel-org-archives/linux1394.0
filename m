Message-ID: <50170E3D.6070700@redhat.com>
Date: Mon, 30 Jul 2012 15:44:13 -0700
From: Andy Grover <agrover@redhat.com>
MIME-Version: 1.0
Subject: sbp_parse_wwn
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Boot <bootc@bootc.net>
Cc: target-devel <target-devel@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

Hi Chris,

I'm looking at sbp_parse_wwn and wondering if it can't be simpler. What
format is is converting from? Does this function need to handle \0 and
\n or can it just fail unless 16 ascii chars in (0-9 or a-f) are given?

Why is SBP_NAMELEN 32 instead of 16?

Should we let the name format start with "0x" so it lines up with guids
in sysfs?

Thanks -- Regards -- Andy

p.s. accessed a sbp target lun on Win7 without issue! very cool.



