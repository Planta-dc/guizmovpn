#ifndef PCAP_H
#define PCAP_H

#include <stdio.h>

typedef struct pcap pcap_t;

struct bpf_program { int x; };

struct pcap_pkthdr {
    unsigned int caplen;
    unsigned int len;
};

typedef void (*pcap_handler)(unsigned char *, const struct pcap_pkthdr *, const unsigned char *);

pcap_t *pcap_open_live(const char *, int, int, int, char *);
int pcap_compile(pcap_t *, struct bpf_program *, const char *, int, unsigned int);
int pcap_setfilter(pcap_t *, struct bpf_program *);
const unsigned char *pcap_next(pcap_t *, struct pcap_pkthdr *);
int pcap_dispatch(pcap_t *, int, pcap_handler, unsigned char *);
void pcap_close(pcap_t *);
char *pcap_lookupdev(char *);
int pcap_datalink(pcap_t *);
int pcap_inject(pcap_t *, const void *, size_t);
char *pcap_geterr(pcap_t *);

#endif