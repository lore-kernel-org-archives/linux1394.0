Subject: [Fwd: [libdc1394-devel] Estimates on how long it would take to
	enhance or duplicate video1394 module]
From: Damien Douxchamps <ddouxcha@is.naist.jp>
Message-Id: <1117762217.2451.2.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun  2 18:33:10 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>
Cc: bdrew@gmu.edu

Hi Brendan,

I forward this to the linux1394-devel list as this topic is more related
to kernel developement.

Damien

-------- Forwarded Message --------
From: Brendan Drew <bdrew@gmu.edu>
To: libdc1394 <libdc1394-devel@lists.sourceforge.net>
Subject: [libdc1394-devel] Estimates on how long it would take to
enhance or duplicate video1394 module
Date: Thu, 02 Jun 2005 11:36:33 -0600
A couple questions for the gurus:

1) How much effort do you estimate it would take for a person with no
prior kernel level programming experience to augment video1394 such that
it can drop either 1 or 11 header quadlets (depending on what it's been
told to do via ioctl calls)?

2) If (1) is unfeasible, how long do you estimate it would take for
someone with no prior kernel level programming experience to build a new
module which includes the same functionality as video1394 but with the
ability to drop variable numbers of header quadlets per packet?

3) In video1394, is it hardware or the kernel module itself which strips
out the header quadlets? If it is hardware, are the number of header
quadlets stripped programmable or is it fixed to 1?

I've tried reading the source for video1394 and suffice it to say it was
*way* over my head. The comments (and general lack thereof) aren't
overly helpful either.

If you would be interested in working on this (you would be
compensated), please email me at
brendan.drew@remove-this.piece.perceptek-robotics.com I would need to
check, but my expectation is that with high probability any work that is
done to this end would be released under the GPL.

Thanks!



-------------------------------------------------------
This SF.Net email is sponsored by Yahoo.
Introducing Yahoo! Search Developer Network - Create apps using Yahoo!
Search APIs Find out how you can build Yahoo! directly into your own
Applications - visit http://developer.yahoo.net/?fr=offad-ysdn-ostg-q22005
_______________________________________________
Mailing list for libdc1394-devel
libdc1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/libdc1394-devel

-- 
  _    Damien 'Takahara' Douxchamps, PhD
 ('-   Post-doctoral investigator
 //\   Image Processing Group, Nara Institute of Science and Technology
 V_/_  http://chihara.aist-nara.ac.jp/





