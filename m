Message-Id: <5.2.1.1.0.20030924151218.033c52c0@box.ing.unibs.it>
From: Francesco Gringoli <francesco.gringoli@box.ing.unibs.it>
Subject: exclusive_login
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 24 06:24:01 2003
Content-Type: text/plain; charset="us-ascii"; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

has anybody done some experiments with the sbp2 module
trying to attach the same external hd box to more than one host?

I'm currently using a nec chipset controller and a dvico external hd box.
Everything is ok when I try a single host setup.
But when I connect the hd box to both hosts, setting
"sbp2_exclusive_login=0", I get errors
about the inability of the dvico to support not exclusive login.

Has anyone succeeded? If yes, which combination
of ieee1394 controller/hd external box?

Thanks,
bye
Francesco Gringoli




