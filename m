Message-ID: <26d2cb010701172035p170475bdube47f54c12268f75@mail.gmail.com>
Date: Thu, 18 Jan 2007 14:35:35 +1000
From: "leon zadorin" <leonleon77@gmail.com>
Subject: Bug report for libiec61883 (MacPro)
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bcollins@debian.org, linux1394-devel@lists.sourceforge.net

Hi all,

just a prelim. "heads up" on a bug with libiec61883, linux and MacPro
(I don't have access to the machine in question at the moment so no
"lspci" and other such logs [will follow up with such if needed], but
i expect the problem to be exceptionally easy to reproduce)...

On MacPro, kernel 2.6.18 (replicated also on kernel 2.6.19.2) and
libiec61883 (latest dowload from
http://www.linux1394.org/dl/libiec61883-1.1.0.tar.gz):
running "test-dv" and or "test-mpeg2" (from examples subdir) freezes
the whole machine. Anyone else with MacPro able to reproduce the prob?

Preliminary system info:
MacPro (2.6GHZ), Texas Instruments TSB82AA2 firewire chipset,
IEEE-1394b Link Layer Controller revision 1.

leon.



