From: "Y. Yu" <yongyu.ee@polyu.edu.hk>
Subject: About speed of 800M card
Message-ID: <000001c519d9$cd6bf850$52ed849e@yy1945>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 23 11:02:26 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,All:

   Did anybody evaluate the 800M 1394 card speed? I found using raw1394
interface in single thread the 800M card can only sustain a speed less than
300Mbit/s. Comparing to Under Windows, using TCP/IP over 1394, also single
thread, the same card can sustain a speed around 600Mbit/s.
   Although I can improve the overall performance of Linux 1394 by using
multiple threads, why using single thread under Windows get much better
performance than using single thread under Linux? Is that because the TCP/IP
layer of windows employs some optimization mechanisms inside (such as using
multi-thread)?=20
Hope someone can help about the question, thanks in advance!

Jeremy





