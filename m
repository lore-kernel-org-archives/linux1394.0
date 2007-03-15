Message-ID: <45F933E4.1020100@joow.be>
Date: Thu, 15 Mar 2007 12:54:12 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: [ANN] FreeBoB bugfix release - libfreebob-1.0.3
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, linux-audio-dev@music.columbia.edu

Dear FireWire enabled Linux audio users,

libfreebob 1.0.3 is available as from today. It is downloadable at our
SourceForge page:
http://downloads.sourceforge.net/freebob/libfreebob-1.0.3.tar.gz

This is a maintenance release for the freebob 1.0 branch, and contains
no new features.

It fixes two bugs:
- a buffer reset bug that prevented jackd freewheeling from working.
- a bug that caused MIDI output to fail on all but the last channel of a
device.

Greets,

Pieter






