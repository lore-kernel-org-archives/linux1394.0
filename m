Message-ID: <3E3455D6.4010203@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: announcement: 1394commander and amdtpplay
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jan 26 13:42:05 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>, Linux1394-user <linux1394-user@lists.sourceforge.net>

I am happy to announce two tools to the Linux1394 community.
Both can be downloaded at 
http://www.ict.tuwien.ac.at/ieee1394/opensource.html (at the bottom of 
that page).

1394commander
-------------
This tool allows access to the 1394 bus using libraw1394. It is a 
console application (no GUI) and provides options to issue read, write 
and lock commands. The main advantages over other tools available (like 
gscanbus) is, that it exactly reports acknowledge and response code (it 
does not just print "error") and that it is possible to do all lock 
subcommands.
That tool has already been available for download for a while, but I am 
not sure, whether I annonced it. Anyway, I did a small cleanup now, 
added a short README and made it use the autotools.

amdtpplay
---------
This tool plays an audio stream received form the IEEE 1394 bus on the 
local soundcard. The stream must be available as isochronous data stream 
according to the Audio and Music Data Transmission Protocol (IEC 
61883-6). This program was developed by Christian Gemeiner during a 
university course under my supervision.
It is a nice tool and I have been using it for quite a while to listen 
to audio streams provided by components of a Sony LISSA HiFi set.
Three comments about this program:
1) That program does neither etablish 61883 connections nor issue AV/C 
commands. You must make sure, that there is an isochronous data flow, 
using other means.
2) It uses the old iso reception API of libraw1394. But I think, it will 
not be difficult to port it to the very new rawiso API.
3) It uses a very simple synchronization algorithm. The soundcard is set 
to the nominal sampling rate of the arriving data stream. Since the 
local oszillator on the soundcard is either a bit too slow or too fast, 
it will play the samples at a slightly incorrect speed. To cope with 
that problem, the program tries to keep the buffer of the sound card 
filled half. If the buffer tends to run dry, it will double samples for 
a short time; if the buffer tends to fill, it will drop samples. 
Therefore -- depending of the accuracy of the oszillator on your 
soundcard -- you will from time to time hear some artefacts. (BTW: you 
can monitor the state of that buffer by entering statistic at the prompt 
of this program.)

Manfred




