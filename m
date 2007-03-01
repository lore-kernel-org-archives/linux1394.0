Message-ID: <26d2cb010702282346n7df41f80mec2d4d5379acae8f@mail.gmail.com>
Date: Thu, 1 Mar 2007 17:46:14 +1000
From: "leon zadorin" <leonleon77@gmail.com>
Subject: find out iso channel(s) used by a given node/(device-in-the-node) via
	libraw1394
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

sorry if this is not the right place to ask...

my understanding of the isochronous channels is:
the node (e.g. firewire camera) which sends isochronous data will be
dynamically given a channel number (if possible) to send data on...

in terms of libraw1394 API, then:
if I have 2 cameras attached to the same bus - i presume it is then
possible that each camera will have its own channel to send data (e.g.
DV) on...

So, if I want to receive iso data from node A  - how would I find out
the isochronous channel that this node (e.g. camera) is using? I don't
want to use broadcast ch (63)... is there some kind of api call to
obtain (if any) iso channels used by a given node. Ideally, one would
like to have GUID (e.g. for the camera) and be able to say "ah, this
camera is streaming on ch XXX" ... or may be I am not understanding
the whole iso ch thing correctly...

Kind regards Leon.



