Message-ID: <3EE91C77.7080701@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: debug help... please...
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 12 17:37:06 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

I'm a novice enough C programmer I guess, this one's just baffling me though. I have a 1394 program which has ceased to behave well in the last couple of weeks. I was doing unit tests at my box, but not full integration tests, and somewhere in there... things went bad.

This program used to have multiple threads, a dedicated one for isoc reading, and another for writing. I used different handles, but just to be safe, I've commented out the writer for now, so that's not the issue. The nature of the isoc data that comes across is such that I can tell as I stream through it when things have gone awry. I also have a separate simple "capture" program which uses nearly the same code to just accumulate and report batches of the isoc data stream. It's working fine. So I have to assume that the rest of my components are fine, but my main processing program has got a bug in it some how. I believe its some sort of memory bug. I've added some good ol' logging code in processing callback, it looks something like...

static enum raw1394_iso_disposition isoCommandsHandler(raw1394handle_t handle,
                        uint8_t *data,
                        uint32_t len,
                        uint8_t channel,
                        uint8_t tag,
                        uint8_t sy,
                        uint32_t cycle,
                        uint32_t dropped)
{
    pObjectProcessorContext pObjectProcessor;
    uint32_t origLen = len;
    if(len == 0)
    {
        return RAW1394_ISO_OK;
    }
    pObjectProcessor = objectProcessors[channel];
    if(pObjectProcessor)
    {
        uint32_t *eachCommand = (uint32_t*)data;
        uint32_t *lastCommand = (uint32_t*)(data + len);
        LOGICAL wasSynced;
        LOGICAL snapped = FALSE;
        for(;eachCommand < lastCommand; eachCommand++)
        {
            wasSynced = !ProcessorValue(synchronize);
            processNextCommand(pObjectProcessor, *eachCommand);
            if(ProcessorValue(synchronize) && wasSynced && !snapped) // this is where the data integrity is checked
            {
                snapped = TRUE;
                FILE * fs = fopen("breakSnap", "a");
                int i;
                fprintf(fs, "\n--------------%u---%u--%u----", cycle, len, origLen);
                for(i = 0; i < (len / 4); i++)
                {
                    prettyPrintIPCommand(fs, ((uint32_t*)data)[i]);
                }
                fclose(fs);
            }
        }
        ProcessorValue(ejectTime) = HALF(cycle);
    }
    if(dropped)
    {
        printf("dropped packets\n");
        droppedPackets += dropped;
    }
    return RAW1394_ISO_OK;

ok so what's weird, is that some of the *data elements start to get weird. And then after a while, some of the parameters coming in via the callback get weird! IOW, originally, the log of the len will show 256, which is what the things configured to. After a bit, though, it will cease being 256 and start being other random values. I even captured right at the beginning of the callback, thinking I was trashing it after the callback started somehow, but its not. Which confuses me. I thought the kernel driver _set_ that value? How would it be getting it wrong? Any ideas/suggestions/etc... highly appreciated.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




