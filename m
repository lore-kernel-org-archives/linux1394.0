Message-ID: <40E554CF.1090806@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: announcement: new version of amdtpplay
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul  2 05:29:02 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>, Linux1394 User <linux1394-user@lists.sourceforge.net>

I released a new version (version 0.2) of amdtpplay. This tool can be 
used to play streams received over IEEE 1394 according to the Audio and 
Music Data Transmission Protocol (aka IEC 61883-6), e.g. streams from 
the Sony LISSA HiFi set.

The major improvements since the last release are:
*) The rawiso API is now used for isochronous reception. Perhaps this 
was the last application which switched to the rawiso API. I do not know 
other applications, which still use the old iso API.
*) Now ALSA is supported for audio output. If ALSA (the sound system of 
Linux 2.6 kernels) is found on configure time, it will used by default. 
Otherwise OSS will be used.
*) A much better synchronisation algorithm is used. We now use the 
timestamp (SYT field) in the CIP header to determine, if we have to 
insert or discard samples. This is less disruptive than the old solution 
(which just tried to keep the audio buffer half filled) and leads to 
much smoother sound.
*) The user interface was reworked. It is now more similar to 
mpeg2ts1394dec.

The new version can be found at:
http://www.ict.tuwien.ac.at/ieee1394/opensource.html

Special thanks to Hermann Rofner, Domenico Rubini who implemented major 
parts of these improvements.

Manfred




