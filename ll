drivers = pd.DataFrame({k: data.nlargest(10, 'loss').Grouping.tolist() + [None]*max(0,10-len(data))
                        for k,(_,data) in samples.items() if len(data) >= 2 and (k=='IT01' or len(data)<len(h))},
                       index=range(1,11))
drivers.index.name = 'Loss rank'
display(drivers)
