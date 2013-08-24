Date: Sat, 24 Aug 2013 11:09:18 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: jackd+ffado causes kernel lock ups
Message-ID: <20130824110918.2ba15313@stein>
In-Reply-To: <20130824082705.GA20641@marvin.atrad.com.au>
References: <1377118976.933174892@f312.i.mail.ru>
	<20130824062151.GA20471@marvin.atrad.com.au>
	<20130824082705.GA20641@marvin.atrad.com.au>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ffado-devel@lists.sourceforge.net
Cc: Andreas Hehn <ffado@noiseload.de>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@just42.net>, =?UTF-8?B?0JjQu9GM0Y8=?= <ilia_2s@mail.ru>

Quoting for linux1394-devel without further comment.

On Aug 24 Jonathan Woithe wrote:
> Hi again
> 
> On Sat, Aug 24, 2013 at 03:51:51PM +0930, Jonathan Woithe wrote:
> > I did notice that ffado appeared to have some trouble starting the streaming
> > interface of the FF800 in the early stages of the run.  I don't know why
> > this would suddenly be an issue (it was fine 2 days ago) and it's something
> > else I need to look into.  However, even if this were the case it should not
> > be capable of crashing the kernel like this.
> > :
> > My suspicion at present is that there is a bug in ffado's Fireface driver
> > relating to sample rates which is causing sync problems at start up. 
> > However, I wouldn't have thought that this should be sufficient to trip the
> > kernel up and freeze the machine solid.
> 
> I was able to capture enough of the verbose log to conclude that there is no
> sample rate mismatch occuring in my case.  The log looks completely normal
> during the early stages of streaming startup.  Eventually we see this:
> 
>  StreamProcessor 0x8bc3958, Transmit:
>   Port, Channel    : 0, 0
>   Packets, Dropped, Skipped : 2085, 0, 0
>   Now                   : 01628100932 (066s 1980c 2372t)
>   Xrun?                 : False
>   State                 : ePS_Running
>   Buffer                : 0x8bc4a20
>   Framerate             : Nominal: 48000, Sync: 47987.729349, Buffer 48000.000000
>   TimestampedBuffer (0x8bc4a20): 1641 frames, 1641 events
>    Timestamps           : head: 1628482387.000, Tail: 1629322579.000, Next tail: 1629584723.000
>     Head - Tail         :    -840192.000 (-1641.000000 frames)
>    DLL Rate             : 262144.000000 (512.000000)
>    DLL Bandwidth        : 4.069010e-08 1/ticks (1.000000 Hz)
> 11415293453: Debug (RmeTransmitStreamProcessor.cpp)[ 328] generatePacketData: ticks per frame: 512 7 112 (len=784)
> 11415308740: Debug (StreamProcessor.cpp)[ 430] putPacket: Should update state to Running
> 11415308746: Debug (StreamProcessor.cpp)[1705] updateState: Do state transition: ePS_WaitingForStreamEnable => ePS_Running
> 11415308755: Debug (StreamProcessor.cpp)[1631] doRunning: Enter from state: ePS_WaitingForStreamEnable
> 11415308767: Debug (StreamProcessor.cpp)[1636] doRunning: StreamProcessor 0x8bc2990 started running
> 11415308770: Debug (TimestampedBuffer.cpp)[ 102] setBandwidth:  bandwidth 2.034505e-07 => 1.017253e-08
> 11415308777: Debug (StreamProcessor.cpp)[1652] doRunning: State switch complete, dumping SP info...
>  StreamProcessor 0x8bc2990, Receive:
>   Port, Channel    : 0, 1
>   Packets, Dropped, Skipped : 1796, 0, 0
>   Now                   : 01628520308 (066s 2117c 0884t)
>   Xrun?                 : False
>   State                 : ePS_Running
>   Buffer                : 0x8bc2b40
>   Framerate             : Nominal: 48000, Sync: 48027.246674, Buffer 48027.246674
>   TimestampedBuffer (0x8bc2b40): 0000 frames, 0000 events
>    Timestamps           : head: 1628467200.000, Tail: 1628467200.000, Next tail: 1628470781.967
>     Head - Tail         :          0.000 (0.000000 frames)
>    DLL Rate             : 3581.966736 (511.709534)
>    DLL Bandwidth        : 1.017253e-08 1/ticks (0.250000 Hz)
> 
> All this is normal and indicates that we have acquired sync with the device. 
> The sync rates are believable and there's no reason to believe anything is
> going wrong.  Then I get this:
> 
> 11415308938: Debug (StreamProcessorManager.cpp)[ 842] syncStartAll:   initial time of transfer 1628729206, rate 511.734222...
> 11415308948: Debug (StreamProcessorManager.cpp)[ 861] syncStartAll:   preset transmit tail TS 1629306953, rate 511.734222...
> 11415308953: Debug (StreamProcessorManager.cpp)[ 872] syncStartAll:    => transmit head TS 1628646304, fc=1291...
> 11415308958: Debug (StreamProcessorManager.cpp)[ 888] alignReceivedStreams: Aligning received streams...
> 11415309025: Debug (StreamProcessorManager.cpp)[ 905] alignReceivedStreams:  averaging over 37 periods...
> 11415319682: Warning (IsoHandlerManager.cpp)[1656] getPacket: reconstructed CTR counter discrepancy
> 11415319688: Warning (IsoHandlerManager.cpp)[1662] getPacket:  ingredients: 89B, 8689B000, 8489BA89, 8489C5B9, 84880A89, 67, 66, 66, 1628786313
> 11415319693: Warning (IsoHandlerManager.cpp)[1663] getPacket:  diffcy = 27 
> 11415319922: Warning (IsoHandlerManager.cpp)[1656] getPacket: reconstructed CTR counter discrepancy
> 11415319926: Warning (IsoHandlerManager.cpp)[1662] getPacket:  ingredients: 89C, 8689C000, 8489CA89, 8489E4AB, 84880A89, 67, 66, 66, 1628789385
> 11415319931: Warning (IsoHandlerManager.cpp)[1663] getPacket:  diffcy = 28 
> :
> 11415324396: Warning (IsoHandlerManager.cpp)[1656] getPacket: reconstructed CTR counter discrepancy
> 11415324400: Warning (IsoHandlerManager.cpp)[1662] getPacket:  ingredients: 8B2, 868B2000, 848B2A89, 848C2228, 84880A89, 67, 66, 66, 1628856969
> 11415324404: Warning (IsoHandlerManager.cpp)[1663] getPacket:  diffcy = 50 
> 11415333361: Debug (StreamProcessorManager.cpp)[1294] waitForPeriod:  wait extended since period not ready...
> 11415333616: Debug (StreamProcessorManager.cpp)[1294] waitForPeriod:  wait extended since period not ready...
> 
> The last line repeats until the end of the log:
> 
> 11415893961: Debug (StreamProcessorManager.cpp)[1294] waitForPeriod:  wait extended since period not ready...
> 11415894210: Debug (StreamProcessorManager.cpp)[1294] waitForPeriod:  wait extended since period not ready...
> 
> Based on this I can't say that FFADO is misbehaving here in a way which
> would be expected to crash the kernel.  I will look into the cause of these
> "reconstructed CTR counter discrepancy" messages and what exactly they mean
> since this could add to our understanding of the problem.  However, as can
> be seen, we receive a over 1800 packets successfully before this problem is
> noted.
> 
> 
> Plus there's still this mystery as to why this problem appeared out of the
> blue today when everything was fine a couple of days ago.
> 
> Regards
>   jonathan

-- 
Stefan Richter
-=====-===-= =--- ==---
http://arcgraph.de/sr/



