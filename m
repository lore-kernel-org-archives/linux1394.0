Message-ID: <45433.64.6.108.100.1097684414.squirrel@www.dennedy.org>
Subject: Re: AV/C Tuner CSROM
From: <dan@dennedy.org>
In-Reply-To: <4733EC63A1B1D74A9E5034CC5D2A51F65D9882@korreo.ikerlan.es>
References: <4733EC63A1B1D74A9E5034CC5D2A51F65D9882@korreo.ikerlan.es>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 13 09:22:33 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: JBilbao@ikerlan.es
Cc: jrg@monsterbot.com, openh323@openh323.org, linux1394-devel@lists.sourceforge.net

> Hi,
>
> I am searching information about the CSROM configuration of
> a Digital AV/C TUNER device. I just want to know the configuration of
> any real tuner or the way I could simulate one
>
> If anyone has used any 1394 AV/C tuner (or just have seen or read
> anything about this),
> please contact me!!!!!!

There has been very little interest on AV/C Tuner round here so far. You
should purchase the spec from 1394 Trade Association:http://www.1394ta.org/Technology/Specifications/specifications.htm

There is very little ROM/register-based functionality in AV/C; it is
mostly FCP (Function Control Protocol), which you can think of like an
RPC. FCP API is available in libraw1394. http://sf.net/projects/libavc1394
implements a higher level API over FCP to make AV/C easier. There is only
one high level API specific to Tape Recorder/Player class devices
implemented in libavc1394. Nevertheless, it provides a good example how to
use the core libavc1394 api. With the spec, it should be pretty simple to
implement functions for Tuner.





